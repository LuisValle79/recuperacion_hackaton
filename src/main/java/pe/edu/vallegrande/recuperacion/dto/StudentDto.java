package pe.edu.vallegrande.recuperacion.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class StudentDto {
    private Long id;
    private String dni;
    private String firstName;
    private String lastName;
    private String promotion;
    private LocalDate date;
}