package pe.edu.vallegrande.recuperacion.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import pe.edu.vallegrande.recuperacion.dto.StudentDto;
import pe.edu.vallegrande.recuperacion.entity.Student;
import pe.edu.vallegrande.recuperacion.repository.StudentRepository;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class StudentService {
    
    private final StudentRepository studentRepository;
    
    public List<StudentDto> getAllStudents() {
        return studentRepository.findAll().stream()
                .map(this::convertToDto)
                .collect(Collectors.toList());
    }
    
    public Optional<StudentDto> getStudentById(Long id) {
        return studentRepository.findById(id)
                .map(this::convertToDto);
    }
    
    public Optional<StudentDto> getStudentByDni(String dni) {
        return studentRepository.findByDni(dni)
                .map(this::convertToDto);
    }
    
    public StudentDto createStudent(StudentDto studentDto) {
        if (studentRepository.existsByDni(studentDto.getDni())) {
            throw new RuntimeException("Student with DNI " + studentDto.getDni() + " already exists");
        }
        
        Student student = convertToEntity(studentDto);
        Student savedStudent = studentRepository.save(student);
        return convertToDto(savedStudent);
    }
    
    public Optional<StudentDto> updateStudent(Long id, StudentDto studentDto) {
        return studentRepository.findById(id)
                .map(existingStudent -> {
                    existingStudent.setDni(studentDto.getDni());
                    existingStudent.setFirstName(studentDto.getFirstName());
                    existingStudent.setLastName(studentDto.getLastName());
                    existingStudent.setPromotion(studentDto.getPromotion());
                    existingStudent.setDate(studentDto.getDate());
                    return convertToDto(studentRepository.save(existingStudent));
                });
    }
    
    public boolean deleteStudent(Long id) {
        if (studentRepository.existsById(id)) {
            studentRepository.deleteById(id);
            return true;
        }
        return false;
    }
    
    private StudentDto convertToDto(Student student) {
        return new StudentDto(
                student.getId(),
                student.getDni(),
                student.getFirstName(),
                student.getLastName(),
                student.getPromotion(),
                student.getDate()
        );
    }
    
    private Student convertToEntity(StudentDto studentDto) {
        return new Student(
                studentDto.getId(),
                studentDto.getDni(),
                studentDto.getFirstName(),
                studentDto.getLastName(),
                studentDto.getPromotion(),
                studentDto.getDate()
        );
    }
}