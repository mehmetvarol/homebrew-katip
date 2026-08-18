# homebrew-katip

[Katip](https://github.com/mehmetvarol/katip) için Homebrew tap'i — Türkçe+İngilizce
karışık konuşma için tamamen yerel macOS dikte uygulaması.

Bu tap **kaynaktan derler**, notarize edilmiş bir binary dağıtmaz — Apple Developer
Program üyeliği (99 $/yıl) gerektirmez. Bunun bedeli: ad-hoc imza, yani her
güncellemede TCC izinlerini (Mikrofon/Erişilebilirlik/Giriş İzleme) yeniden verman
gerekir. Detay: `brew info katip` çıktısındaki uyarılar.

## Kurulum

```
brew install --HEAD mehmetvarol/katip/katip
rm -rf /Applications/Katip.app && cp -R "$(brew --prefix katip)/Katip.app" /Applications/Katip.app
```

İkinci satır olmadan Katip Spotlight'ta çıkmaz (`brew`'un kurduğu yer indekslenmiyor).
Her `brew upgrade katip` sonrası bu satırı tekrar çalıştır.

## How do I install these formulae?

`brew install mehmetvarol/katip/<formula>`

Or `brew tap mehmetvarol/katip` and then `brew install <formula>`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "mehmetvarol/katip"
brew "<formula>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
