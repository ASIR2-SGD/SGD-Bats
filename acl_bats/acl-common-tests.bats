#username=$(ls -1 /etc/apache2/sites-enabled/ | egrep '^.+\.aula82\.local\.conf$' | sed -E 's/^(.+)\.aula82.*$/\1/')
#arithmetic format('%02d'%i)
#incus file push -r SGD-Bats/* acl/tmp/bats 

setup() {  
    load "${BATS_TEST_DIRNAME}/../common/common_setup"
    _common_setup  
}

@test "02.users created" {
    grep asir2_1 /etc/passwd
    grep asir2_2 /etc/passwd
    grep asir1_1 /etc/passwd
    grep asir1_2 /etc/passwd
    grep smr1a_1 /etc/passwd
    grep smr1a_2 /etc/passwd   
    grep teacher1 /etc/passwd 
    grep teacher2 /etc/passwd
}

@test "03.existance of groups" {    
    grep student /etc/group
    grep teacher /etc/group
    grep asir2 /etc/group
    grep asir1 /etc/group
    grep smr1a /etc/group
}

@test "04. users belong to class groups" { 
    id -nG asir2_1 | grep "\basir2\b"
    id -nG asir2_2 | grep "\basir2\b"
    id -nG asir1_1 | grep "\basir1\b"
    id -nG asir1_2 | grep "\basir1\b"
    id -nG smr1a_1 | grep "\bsmr1a\b"
    id -nG smr1a_2 | grep "\bsmr1a\b"
    
}
@test "05. users belong to student and teacher groups" { 
    id -nG asir2_1 | grep "\bstudent\b"
    id -nG asir2_2 | grep "\bstudent\b"
    id -nG asir1_1 | grep "\bstudent\b"
    id -nG asir1_2 | grep "\bstudent\b"
    id -nG smr1a_1 | grep "\bstudent\b"
    id -nG smr1a_2 | grep "\bstudent\b"
    id -nG teacher1 | grep "\bteacher\b"
    id -nG teacher2 | grep "\bteacher\b"    
}