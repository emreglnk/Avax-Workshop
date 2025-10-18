// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// Bu akıllı kontrat, katılımcıların Avalanche ağına bir mesaj bırakmasını sağlar.
contract ZiyaretciDefteri {
    // Her adrese karşılık gelen bir mesajı saklamak için bir mapping kullanıyoruz.
    // public anahtar kelimesi, bu veriyi herkesin okuyabilmesini sağlar.
    mapping(address => string) public mesajlar;

    // Birisi yeni bir mesaj bıraktığında tetiklenecek bir 'event' (olay).
    // Dış dünya bu olayı dinleyerek kontrattaki değişikliklerden haberdar olabilir.
    event YeniMesaj(address indexed gonderen, string mesaj);

    /**
     * @dev Blockchain'e kalıcı bir mesaj bırakmak için kullanılan fonksiyon.
     * Fonksiyonu çağıran kişinin (msg.sender) mesajını kaydeder.
     * Eğer daha önce bir mesaj bırakmışsa, üzerine yazar.
     */
    function mesajBirak(string memory _yeniMesaj) public {
        // Fonksiyonu çağıranın adresini ve mesajını alıyoruz.
        address gonderen = msg.sender;

        // Mesajı mapping'e kaydediyoruz.
        mesajlar[gonderen] = _yeniMesaj;

        // YeniMesaj olayını tetikliyoruz ki herkesin haberi olsun.
        emit YeniMesaj(gonderen, _yeniMesaj);
    }
}


