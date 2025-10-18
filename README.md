# Avax Workshop — Katılımcı Adımları

Bu rehber, Avalanche üzerinde Core Cüzdanı ve Fuji Testnet kullanarak bir Solidity kontratını derleyip yayınlamanız için adım adım talimatlar içerir.

## 1) Core Cüzdanını Kurun
1. Tarayıcınıza Core eklentisini kurun: [Core Wallet (resmi sayfa)](https://core.app/download)
2. Eklentiyi açıp yeni cüzdan oluşturun.
3. Kurtarma kelimelerinizi güvenli bir yere yazıp saklayın. Paylaşmayın.

## 2) Fuji Testnet’e Geçin ve Test AVAX Alın
1. Core içinde ağ (Network) menüsünden `Fuji Testnet`’i seçin.
2. Cüzdan adresinizi kopyalayın.
3. Faucet’e gidin: [Avalanche Faucet (Fuji)](https://core.app/tools/testnet-faucet)
4. Adresinizi yapıştırın ve test AVAX talep edin.

## 3) Remix IDE’yi Açın ve Kontratı Oluşturun
1. Remix: [remix.ethereum.org](https://remix.ethereum.org)
2. Sol tarafta `contracts` klasörü altında `ZiyaretciDefteri.sol` dosyası oluşturun.
3. Kontratınızı yazın.

## 4) Derleyin (Compile) ve Yayınlayın (Deploy)
1. Remix’te `Solidity Compiler` sekmesinden sürümü `0.8.18` (veya uyumlu üst sürüm) seçip `Compile ZiyaretciDefteri.sol` butonuna basın.
2. `Deploy & Run` sekmesinde `Environment` olarak `Injected Provider - Core` seçin ve Core bağlantısını onaylayın.
3. `Deploy` butonuna basın; Core cüzdanındaki işlem onayını verin.

## 5) Kontrat ile Etkileşim
1. Remix altındaki `Deployed Contracts` kısmında kontratınızı bulun.
2. `mesajBirak` fonksiyonuna bir mesaj yazın (örn: "Merhaba Bursa!") ve gönderin; Core’da onaylayın.
3. `mesajlar` mapping’ine kendi adresinizi girip `call` ile mesajınızı okuyun.
4. İşlemleri explorer’da görüntülemek için [Snowtrace (Fuji)](https://testnet.snowtrace.io/) adresine kontrat adresinizi veya işlem hash’inizi yapıştırın.

## Yerel Geliştirme (Opsiyonel)
- Aynı kontrat repo içinde `contracts/ZiyaretciDefteri.sol` altında da mevcuttur.
- Remix yerine Hardhat/Foundry gibi araçlarla yerel geliştirme daha sonra eklenebilir.