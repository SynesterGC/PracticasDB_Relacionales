create table medicos(
id_medico serial primary key,
nombre varchar(150) not null,
especialidad varchar(100) not null,
numero_de_licencia int not null unique 
)

insert into medicos(nombre, especialidad, numero_de_licencia)
values('Pepe', 'Experto en valer monda', 12345678)

create table pacientes(
id_paciente serial primary key, 
nombre varchar(150) not null,
fecha_nacimiento date not null,
numero_identificacion int not null unique,
telefono int not null
)

insert into pacientes (nombre, fecha_nacimiento, numero_identificacion, telefono)
values('Juanito', '2000-01-01', 10102010, 300200100)

create table citas(
id_cita serial primary key,
id_medico int references medicos(id_medico),
id_paciente int references pacientes(id_paciente),
fecha date default current_date,
hora time default current_time,
motivo varchar(300) not null,
estado varchar(100) not null check(estado in ('pendiente', 'completado', 'cancelado'))
)

insert into citas(id_medico, id_paciente, motivo, estado)
values(1, 1, 'Prueba de valer monda', 'pendiente')


SELECT * FROM medicos;
SELECT * FROM pacientes;
SELECT * FROM citas;