/* Alumni Registration Validation */

function validateAlumni() {

let name = document.getElementById("name").value;
let email = document.getElementById("email").value;
let year = document.getElementById("year").value;

if(name.trim() === ""){
alert("Please enter your name");
return false;
}

if(email.trim() === ""){
alert("Please enter your email");
return false;
}

if(year.trim() === ""){
alert("Please enter graduation year");
return false;
}

return true;
}


/* Student Profile Validation */

function validateStudent(){

let name = document.getElementById("sname").value;
let email = document.getElementById("semail").value;
let dept = document.getElementById("dept").value;
let year = document.getElementById("syear").value;
let cgpa = document.getElementById("cgpa").value;

if(name.trim() === ""){
alert("Enter student name");
return false;
}

if(email.trim() === ""){
alert("Enter student email");
return false;
}

if(dept.trim() === ""){
alert("Enter department");
return false;
}

if(year.trim() === ""){
alert("Enter graduation year");
return false;
}

if(cgpa.trim() === ""){
alert("Enter CGPA");
return false;
}

if(parseFloat(cgpa) < 0 || parseFloat(cgpa) > 10){
alert("CGPA should be between 0 and 10");
return false;
}

return true;

}


/* Job Post Validation */

function validateJob(){

let title = document.getElementById("title").value;
let company = document.getElementById("jcompany").value;
let location = document.getElementById("location").value;
let salary = document.getElementById("salary").value;

if(title.trim() === ""){
alert("Enter job title");
return false;
}

if(company.trim() === ""){
alert("Enter company name");
return false;
}

if(location.trim() === ""){
alert("Enter job location");
return false;
}

if(salary.trim() === ""){
alert("Enter salary or stipend");
return false;
}

return true;

}