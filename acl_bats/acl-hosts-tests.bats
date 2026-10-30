#username=$(ls -1 /etc/apache2/sites-enabled/ | egrep '^.+\.aula82\.local\.conf$' | sed -E 's/^(.+)\.aula82.*$/\1/')
#arithmetic format('%02d'%i)
#incus file push -r SGD-Bats/* acl/tmp/bats 

setup() {  
    load "${BATS_TEST_DIRNAME}/../common/common_setup"
    _common_setup  
}

@test "00. Access to NFS shared folder in file-srv" {    
    assert_exists '/compartida'    
    assert_exists '/compartida/aula82'    
    assert_exists '/compartida/aula14'    
    assert_exists '/compartida/aula13'    
    assert_exists '/compartida/common'
    assert_exists '/compartida/misc'            
}

@test "01. folder aula13 has the right permisions" {    
    ! su -c 'ls /compartida/aula13' -pg student
    su -c 'ls /compartida/aula13' -pg teacher
    ! su -c 'ls /compartida/aula13' asir2_1
    ! su -c 'ls /compartida/aula13' asir1_1
    su -c 'ls /compartida/aula13' smr1a_1    
    su -c 'ls /compartida/aula13' teacher1    
    ! su -c 'touch /compartida/aula13/TOUCHED && \
            rm /compartida/aula13/TOUCHED' smr1a_2
    su -c 'touch /compartida/aula13/TOUCHED && \
            rm /compartida/aula13/TOUCHED' teacher2
}

@test "02. folder aula82 has the right permisions" {
    ! su -c 'ls /compartida/aula82' -pg student
    su -c 'ls /compartida/aula82' -pg teacher
    su -c 'ls /compartida/aula82' asir2_1
    ! su -c 'ls /compartida/aula82' asir1_1
    ! su -c 'ls /compartida/aula82' smr1a_1   
    su -c 'ls /compartida/aula82' teacher1
    ! su -c 'touch /compartida/aula82/TOUCHED && \
            rm /compartida/aula82/TOUCHED' asir2_2     
    su -c 'touch /compartida/aula82/TOUCHED && \
            rm /compartida/aula82/TOUCHED' teacher2     
}

@test "03. folder aula14 has the right permisions" {    
    ! su -c 'ls /compartida/aula14' -pg student
    su -c 'ls /compartida/aula14' -pg teacher
    ! su -c 'ls /compartida/aula14' asir2_1
    su -c 'ls /compartida/aula14' asir1_1
    ! su -c 'ls /compartida/aula14' smr1a_1   
    su -c 'ls /compartida/aula14' teacher1
    ! su -c 'touch /compartida/aula14/TOUCHED && \
            rm /compartida/aula14/TOUCHED' asir1_1
    su -c 'touch /compartida/aula14/TOUCHED && \
            rm /compartida/aula14/TOUCHED' teacher2     
}

@test "04. folder common the right permisions" {    
    ! su -c 'ls /compartida/common' -pg asir2
    ! su -c 'ls /compartida/common' -pg asir1
    su -c 'ls /compartida/common' -pg teacher
    su -c 'ls /compartida/common' -pg student
    ! su -c 'touch /compartida/common/TOUCHED && \
            rm /compartida/common/TOUCHED' -pg asir2
    su -c 'touch /compartida/common/TOUCHED && \
            rm /compartida/common/TOUCHED' -pg teacher
}

@test "05. folder misc the right permisions" {    
    ! su -c 'ls /compartida/misc' -pg asir2
    ! su -c 'ls /compartida/misc' -pg asir1
    su -c 'ls /compartida/misc' -pg teacher
    su -c 'ls /compartida/misc' -pg student
    ! su -c 'touch /compartida/misc/TOUCHED && \
            rm /compartida/misc/TOUCHED' asir2_1
    ! su -c 'touch /compartida/misc/TOUCHED && \
            rm /compartida/misc/TOUCHED' -pg asir1
    su -c 'touch /compartida/misc/TOUCHED && \
            rm /compartida/misc/TOUCHED' -pg student
    su -c 'touch /compartida/misc/TOUCHED && \
            rm /compartida/misc/TOUCHED' -pg teacher
}

