



// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ProductStorage {
    struct Product {
        uint256 id;
        string name;
        string description;
        uint256 price;
        string imageHash;  // IPFS or decentralized storage hash
        string sellerName;
        string sellerEmail;
        string sellerAddress;
        address seller;
    }

    uint256 public productCount = 0;
    mapping(uint256 => Product) public products;

    event ProductAdded(
        uint256 id,
        string name,
        string description,
        uint256 price,
        string imageHash,
        string sellerName,
        string sellerEmail,
        string sellerAddress,
        address seller
    );

    function addProduct(
        string memory _name,
        string memory _description,
        uint256 _price,
        string memory _imageHash,
        string memory _sellerName,
        string memory _sellerEmail,
        string memory _sellerAddress
    ) public {
        productCount++;
        products[productCount] = Product(
            productCount,
            _name,
            _description,
            _price,
            _imageHash,
            _sellerName,
            _sellerEmail,
            _sellerAddress,
            msg.sender
        );

        emit ProductAdded(
            productCount,
            _name,
            _description,
            _price,
            _imageHash,
            _sellerName,
            _sellerEmail,
            _sellerAddress,
            msg.sender
        );
    }

    function getProduct(uint256 _id) public view returns (
        string memory,
        string memory,
        uint256,
        string memory,
        string memory,
        string memory,
        string memory,
        address
    ) {
        Product memory p = products[_id];
        return (p.name, p.description, p.price, p.imageHash, p.sellerName, p.sellerEmail, p.sellerAddress, p.seller);
    }
}
