// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ProductTransaction {
    
    // Struct to store product transaction details
    struct Transaction {
        string ownerName;
        string productName;
        string price;
        string bankName;
        string ifsc;
        string accountNo;
        address userAddress;
        uint timestamp;
    }

    Transaction[] public transactions; // Array to store all transactions

    event ProductTransactionAdded(
        string ownerName,
        string productName,
        string price,
        string bankName,
        string ifsc,
        string accountNo,
        address userAddress,
        uint timestamp
    );

    // Add a new product transaction
    function makePayment(
        string memory _ownerName,
        string memory _productName,
        string memory _price,
        string memory _bankName,
        string memory _ifsc,
        string memory _accountNo
    ) public {
        Transaction memory newTx = Transaction({
            ownerName: _ownerName,
            productName: _productName,
            price: _price,
            bankName: _bankName,
            ifsc: _ifsc,
            accountNo: _accountNo,
            userAddress: msg.sender,
            timestamp: block.timestamp
        });

        transactions.push(newTx);

        emit ProductTransactionAdded(
            _ownerName,
            _productName,
            _price,
            _bankName,
            _ifsc,
            _accountNo,
            msg.sender,
            block.timestamp
        );
    }

    // Get total number of transactions
    function getTransactionCount() public view returns (uint) {
        return transactions.length;
    }

    // Get transaction by index
    function getTransaction(uint index) public view returns (
        string memory, string memory, string memory,
        string memory, string memory, string memory,
        address, uint
    ) {
        require(index < transactions.length, "Invalid index");
        Transaction memory t = transactions[index];
        return (
            t.ownerName,
            t.productName,
            t.price,
            t.bankName,
            t.ifsc,
            t.accountNo,
            t.userAddress,
            t.timestamp
        );
    }
}
