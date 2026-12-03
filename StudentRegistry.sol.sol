// SPDX-License-Identifier: MIT
pragma solidity ^0.8.16;

contract StudentRegistry{///A student Registry contract
    
    enum RegistrationStatus{ // Students Registration Statuses
        NotRegistered,
        Registered
    }

    Faculty [] public studentRegistry; ///List(Array) of student details

    mapping(string StudentREGNo => Faculty facultyOfStudent  ) StudentDetails;
    mapping (string StudentREGNo => RegistrationStatus Status) Status;
    struct Student{
        string Name;
        string REGNo;
        uint Age;
        uint Level;
    }

    struct Department{
        Student student;
        string DeptName;
    }

    struct Faculty{
        Department dept;
        string FacName;
    }

    Faculty public faculty; //An Automatic getter for recent student details, input...a state variable

    function inputDetails(string calldata _Name, ///This functions assigns and regiters students, maps student id, and registers students reigistration status
                          string calldata _REGNo,
                          uint _Age,
                          uint _Level,
                          string calldata _DeptName,
                          string calldata _FacName
                          ) 
            public {
               require(Status[_REGNo] == RegistrationStatus.NotRegistered, "REGNo Registered"); //Checks If REGNo is already Registered.
               Student memory student = Student(_Name, _REGNo, _Age, _Level); //Local Variable Declared, since not really in use
               Department memory dept = Department (student, _DeptName); //Local Variable Declared, since not really in use
               faculty = Faculty(dept, _FacName);
               studentRegistry.push(faculty); 
               StudentDetails[_REGNo] = faculty; //Maps Student REGNo 
               Status[_REGNo] = RegistrationStatus.Registered;
    }

    function getRegistry() public view returns(Faculty memory){ //Gets the last inputed or last registered student Details currently
        return faculty;
    }

    function getStudentMap(string calldata _REGNo) public view returns(Faculty memory){ //Fetches a Student details with REGNo
        return StudentDetails[_REGNo];
    }

    function getStudentRegistry() public view returns(Faculty [] memory){ //Returns A list(Array) of all students details
        return studentRegistry;
    }

    function checkStudentRegistratioStatus(string memory _REGNo) public view returns(string memory){
        if (Status [_REGNo] == RegistrationStatus.Registered){
            
            return "This REGNo is Registered";
        }
            return "This REGNo is Not Registered";
    }
    


}