// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentRecordManagement {
    
    // Structure to hold student details
    struct Student {
        uint256 id;
        string name;
        uint256 marks;
        bool exists;
    }

    // Mapping from student ID to student details
    mapping(uint256 => Student) private students;

    // Event logs
    event StudentAdded(uint256 id, string name, uint256 marks);
    event MarksUpdated(uint256 id, uint256 newMarks);

    // Function to add a new student
    function addStudent(uint256 _id, string memory _name, uint256 _marks) public {
        require(!students[_id].exists, "Student already exists");
        students[_id] = Student(_id, _name, _marks, true);
        emit StudentAdded(_id, _name, _marks);
    }

    // Function to update student marks
    function updateMarks(uint256 _id, uint256 _newMarks) public {
        require(students[_id].exists, "Student not found");
        students[_id].marks = _newMarks;
        emit MarksUpdated(_id, _newMarks);
    }

    // Function to get student details
    function getStudent(uint256 _id) public view returns (string memory, uint256) {
        require(students[_id].exists, "Student not found");
        Student memory s = students[_id];
        return (s.name, s.marks);
    }
}
