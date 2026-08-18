class Katip < Formula
  desc "Türkçe+İngilizce karışık konuşma için tamamen yerel macOS dikte uygulaması"
  homepage "https://github.com/mehmetvarol/katip"
  license "MIT"
  head "https://github.com/mehmetvarol/katip.git", branch: "main"

  # Tam Xcode DEĞİL — sadece Command Line Tools yeterli (yerelde doğrulandı:
  # DEVELOPER_DIR=/Library/Developer/CommandLineTools ile hem swift build hem
  # tam brew install --HEAD döngüsü sorunsuz geçti). WhisperKit modelleri
  # ÖNCEDEN derlenmiş .mlmodelc olarak Hugging Face'ten iniyor, yerelde
  # CoreML derleyicisi çalışmıyor — tam Xcode'un (10+ GB) sunduğu hiçbir
  # şeye ihtiyaç yok. `depends_on xcode:` gereksiz bir kurulum engeliydi.
  depends_on macos: :sonoma

  # Not: henüz kararlı bir sürüm etiketi (url/sha256) yok — bilerek. Katip
  # şu an "Apple Developer Program" (99 $/yıl) üyeliği olmadan dağıtılıyor,
  # yani notarize edilmiş bir binary sunamıyoruz. Homebrew, imzasız/notarize
  # edilmemiş cask'leri 1 Eylül 2026'dan itibaren tamamen kaldırıyor
  # (Homebrew/brew#20755) — bu formül bilerek KAYNAKTAN DERLER, binary
  # dağıtmaz, o kısıtın hiç kapsamına girmez.
  #
  #   brew install --HEAD mehmetvarol/katip/katip

  def install
    # app/build.sh zaten .app paketini elle kurup imzalıyor (Info.plist,
    # AppIcon, SPM kaynak bundle'ları, codesign). Bu mantığı Ruby'de
    # yeniden yazmak yerine SCRIPTİ ÇAĞIRIYORUZ — build.sh'a yapılan her
    # düzeltme otomatik olarak brew yoluna da yansır.
    ENV["KATIP_DEST"] = prefix
    system "app/build.sh"
  end

  def caveats
    <<~EOS
      Katip.app kuruldu: #{opt_prefix}/Katip.app

      Uygulamalar klasörüne KOPYALAMAK için (sembolik bağlantı değil):
        rm -rf /Applications/Katip.app && cp -R "#{opt_prefix}/Katip.app" /Applications/Katip.app

      ⚠️  Neden kopya, sembolik bağlantı değil: Spotlight #{HOMEBREW_PREFIX} altını
      indekslemiyor (yerelde doğrulandı — bir sembolik bağlantı "katip" aramasında
      hiç çıkmıyordu). Bu adım brew install İÇİNDEN otomatikleştirilemiyor: Homebrew'un
      kurulum sandbox'ı /Applications'a yazmayı reddediyor ("Operation not permitted",
      yerelde doğrulandı) — Cask'lerin aksine Formula'ların böyle bir kanca (hook)
      mekanizması yok. Yukarıdaki komutu HER "brew upgrade katip" sonrası tekrar
      çalıştırman gerekiyor.

      ⚠️  Bu formül KAYNAKTAN DERLER ve Apple Developer Program üyeliği
      gerektirmez — ama bunun bir bedeli var: imza "ad-hoc" (kimliksiz).
      TCC (izin veritabanı) kayıtları imzaya bağlı olduğu için:

        HER "brew upgrade katip" / yeniden derleme SONRASI Mikrofon,
        Erişilebilirlik ve Giriş İzleme izinlerini YENİDEN VERMEN GEREKİR.

      Bu bir hata değil — imzasız dağıtımın doğal sonucu. Kalıcı izin
      istiyorsan Apple Developer Program'a (99 $/yıl) kayıtlı bir kimlikle
      kendin imzalayabilirsin:

        KATIP_SIGN_ID="Developer ID Application: Ad Soyad (TEAMID)" \\
          brew reinstall --HEAD katip

      İlk çalıştırmada macOS Gatekeeper uygulamayı engeller (imzasız/
      notarize edilmemiş). Açmak için:
        Sistem Ayarları → Gizlilik ve Güvenlik → aşağı kaydır → "Yine de Aç"
      (Bu düğme ilk denemeden sonra ~1 saat görünür kalır — kaçırırsan
      uygulamayı yeniden çift tıklayıp süreyi sıfırla.)
    EOS
  end

  test do
    # Mikrofon/model gerektirmeyen tek yol: --rendercard yalnızca PNG
    # üretir ve çıkar. Gerçek bir smoke test — brew test CI'da mikrofon
    # veya TCC izni yok, model de indirilmemiş olur.
    system "#{prefix}/Katip.app/Contents/MacOS/Katip", "--rendercard", testpath
    assert_path_exists testpath/"card-collapsed.png"
  end
end
