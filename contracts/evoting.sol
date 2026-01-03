// SPDX-License-Identifier: MIT

pragma solidity >=0.8.2 <0.9.0;

contract evoting {

    address public owner;
    bool sudahBisaVoting;
    bool votingSelesai;

    constructor() {
        owner = msg.sender;
        sudahBisaVoting = false;
        votingSelesai = false;
    }

    struct Kandidat {
        address alamatKandidat;
        uint jumlahSuara;
    }

    Kandidat[] public kandidat;

    mapping ( address => bool) public sudahMemilih;
    mapping ( address => bool) public userSudahMemilih;

    function tambahKandidat(address _adrs) public  {
        require(msg.sender == owner, "Anda bukan owner");
        require(!sudahMemilih[_adrs], "Alamat sudah terdaftar");
        kandidat.push(Kandidat(_adrs, 0));
        sudahMemilih[_adrs] = true;
    }

    function statusVoting(bool _status) public  {
        require(msg.sender == owner, "Anda bukan owner");
        sudahBisaVoting = _status;
    }

    function totalKandidat() public view returns(uint) {
        return kandidat.length;
    }

    function votingSudahSelesai() public {
        require(msg.sender == owner, "Anda bukan owner");
        votingSelesai = true;
        sudahBisaVoting = false;
    }

    function voting(uint _urutanKandidat) public  {
        require(sudahBisaVoting, "Voting belum dibuka");
        require(!votingSelesai, "Voting sudah selesai");  // ✅ Benar
        require(_urutanKandidat < kandidat.length, "Nomor kandidat tidak ada");
        require(!userSudahMemilih[msg.sender], "Anda sudah pernah memilih");
        require(msg.sender != owner, "Owner tidak bisa voting");

        kandidat[_urutanKandidat].jumlahSuara++;
        userSudahMemilih[msg.sender] = true;
    }

    function siapaYangMenang() public view returns (address, uint) {
        require(!sudahBisaVoting, "Masih Proses voting");
        require(kandidat.length >= 2, "Kandidat belum lengkap");
        require(votingSelesai, "voting belum dilaksanakan");


        uint suaraTertinggi = 0;
        uint indexPemenang = 0;
        
        for (uint i = 0; i < kandidat.length; i++) 
        {
            if (kandidat[i].jumlahSuara > suaraTertinggi) {
                suaraTertinggi = kandidat[i].jumlahSuara;
                indexPemenang = i;
            }
        }
        return (kandidat[indexPemenang].alamatKandidat,kandidat[indexPemenang].jumlahSuara);
    }



    

}