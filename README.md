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
```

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
