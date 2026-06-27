// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentLedger {
    struct Student {
        string name;
        string roll;
        string grade;
    }

    // Mapping to an ARRAY so we don't overwrite
    mapping(address => Student[]) private records;

    function setRecord(string memory _name, string memory _roll, string memory _grade) public {
        records[msg.sender].push(Student(_name, _roll, _grade));
    }

    function getRecords(address _user) public view returns (Student[] memory) {
        return records[_user];
    }
}

###(save as student.sol)
-deploy
-connect to metamask
copy contract id to html code to sync
paste in remix.IDE
