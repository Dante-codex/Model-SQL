-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2025-09-15 21:01:52 CLST
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE AFP 
    ( 
     id_afp NUMBER (4)  NOT NULL , 
     codigo VARCHAR2 (80)  NOT NULL , 
     nombre VARCHAR2 (80)  NOT NULL 
    ) 
;

ALTER TABLE AFP 
    ADD CONSTRAINT AFP_PK PRIMARY KEY ( id_afp ) ;

CREATE TABLE ATENCION 
    ( 
     id_atencion                  NUMBER (12)  NOT NULL , 
     fecha_hora                   TIMESTAMP  NOT NULL , 
     tipo_atencion                VARCHAR2 (12) , 
     modalidad                    VARCHAR2 (12) , 
     diagnostico                  VARCHAR2 (400) , 
     id_paciente                  NUMBER (10) , 
     id_medico                    NUMBER (10) , 
     id_especialidad_atendida     NUMBER (6) , 
     PACIENTE_id_persona          NUMBER (10)  NOT NULL , 
     MEDICO_id_persona            NUMBER (10)  NOT NULL , 
     ESPECIALIDAD_id_especialidad NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE ATENCION 
    ADD CONSTRAINT ATENCION_PK PRIMARY KEY ( id_atencion ) ;

CREATE TABLE CITA_AGENDA 
    ( 
     id_cita             NUMBER (12) , 
     id_paciente         NUMBER (10) , 
     id_especialidad     NUMBER (6) , 
     id_medico           NUMBER (10) , 
     tipo_atencion       VARCHAR2 (12) , 
     modalidad           VARCHAR2 (12) , 
     fecha_cita          TIMESTAMP , 
     estado              VARCHAR2 (12) , 
     PACIENTE_id_persona NUMBER (10)  NOT NULL , 
     MEDICO_id_persona   NUMBER (10)  NOT NULL 
    ) 
;

CREATE TABLE COMUNA 
    ( 
     id_comuna        NUMBER (6)  NOT NULL , 
     nombre           VARCHAR2 (80)  NOT NULL , 
     id_region        NUMBER (4)  NOT NULL , 
     REGION_id_region NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna ) ;

CREATE TABLE ESPECIALIDAD 
    ( 
     id_especialidad NUMBER (6)  NOT NULL , 
     nombre          VARCHAR2 (80)  NOT NULL 
    ) 
;

ALTER TABLE ESPECIALIDAD 
    ADD CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY ( id_especialidad ) ;

CREATE TABLE EXAMEN 
    ( 
     id_examen               NUMBER (10)  NOT NULL , 
     codigo                  VARCHAR2 (20)  NOT NULL , 
     nombre                  VARCHAR2 (120)  NOT NULL , 
     tipo_muestra            VARCHAR2 (60)  NOT NULL , 
     condiciones_preparacion VARCHAR2 (200)  NOT NULL 
    ) 
;

ALTER TABLE EXAMEN 
    ADD CONSTRAINT EXAMEN_PK PRIMARY KEY ( id_examen ) ;

CREATE TABLE INSTITUCION_SALUD 
    ( 
     id_institucion_salud NUMBER (4)  NOT NULL , 
     codigo               VARCHAR2 (10)  NOT NULL , 
     nombre               VARCHAR2 (80)  NOT NULL , 
     tipo                 VARCHAR2 (10)  NOT NULL 
    ) 
;

ALTER TABLE INSTITUCION_SALUD 
    ADD CONSTRAINT INSTITUCION_SALUD_PK PRIMARY KEY ( id_institucion_salud ) ;

CREATE TABLE MEDICO 
    ( 
     id_persona                             NUMBER (10)  NOT NULL , 
     fecha_ingreso                          DATE  NOT NULL , 
     id_especialidad                        NUMBER (6) , 
     id_unidad                              NUMBER (4) , 
     id_afp                                 NUMBER (4) , 
     id_institucion_salud                   NUMBER (4) , 
     id_supervisor                          NUMBER (10) , 
     ESPECIALIDAD_id_especialidad           NUMBER (6)  NOT NULL , 
     UNIDAD_ATENCION_id_unidad              NUMBER (4)  NOT NULL , 
     AFP_id_afp                             NUMBER (4)  NOT NULL , 
--  ERROR: Column name length exceeds maximum allowed length(30) 
     INSTITUCION_SALUD_id_institucion_salud NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PK PRIMARY KEY ( id_persona ) ;

CREATE TABLE ORDEN_EXAMEN_ITEM 
    ( 
     id_item              NUMBER (12)  NOT NULL , 
     id_orden             NUMBER (12) , 
     id_examen            NUMBER (10) , 
     estado               VARCHAR2 (15) , 
     resultado            VARCHAR2 (400) , 
     fecha_resultado      DATE , 
     observaciones        VARCHAR2 (400) , 
     ATENCION_id_atencion NUMBER (12)  NOT NULL , 
     PACIENTE_id_persona  NUMBER (10)  NOT NULL , 
     MEDICO_id_persona    NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE ORDEN_EXAMEN_ITEM 
    ADD CONSTRAINT ORDEN_EXAMEN_ITEM_PK PRIMARY KEY ( id_item ) ;

CREATE TABLE PACIENTE 
    ( 
     id_persona       NUMBER (10)  NOT NULL , 
     sexo             CHAR (1)  NOT NULL , 
     fecha_nacimineto DATE 
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PK PRIMARY KEY ( id_persona ) ;

CREATE TABLE PAGO_ATENCION 
    ( 
     id_pago              NUMBER (12) , 
     monto                NUMBER (12) , 
     tipo_pago            VARCHAR2 (12) , 
     fecha_pago           DATE , 
     ATENCION_id_atencion NUMBER (12)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX PAGO_ATENCION__IDX ON PAGO_ATENCION 
    ( 
     ATENCION_id_atencion ASC 
    ) 
;

CREATE TABLE PERSONA 
    ( 
     id_persona       NUMBER (10)  NOT NULL , 
     rut              VARCHAR2 (12)  NOT NULL , 
     nombre_completo  VARCHAR2 (120)  NOT NULL , 
     direccion        VARCHAR2 (150)  NOT NULL , 
     id_comuna        NUMBER (6)  NOT NULL , 
     COMUNA_id_comuna NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE PERSONA 
    ADD CONSTRAINT PERSONA_PK PRIMARY KEY ( id_persona ) ;

CREATE TABLE REGION 
    ( 
     id_region NUMBER (4)  NOT NULL , 
     nombre    VARCHAR2 (60)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

CREATE TABLE Relation_17 
    ( 
     EXAMEN_id_examen          NUMBER (10)  NOT NULL , 
     ORDEN_EXAMEN_ITEM_id_item NUMBER (12)  NOT NULL 
    ) 
;

ALTER TABLE Relation_17 
    ADD CONSTRAINT Relation_17_PK PRIMARY KEY ( EXAMEN_id_examen, ORDEN_EXAMEN_ITEM_id_item ) ;

CREATE TABLE Relation_19 
    ( 
     PACIENTE_id_persona NUMBER (10)  NOT NULL , 
     MEDICO_id_persona   NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Relation_19 
    ADD CONSTRAINT Relation_19_PK PRIMARY KEY ( PACIENTE_id_persona, MEDICO_id_persona ) ;

CREATE TABLE Relation_20 
    ( 
     ATENCION_id_atencion NUMBER (12)  NOT NULL , 
     EXAMEN_id_examen     NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Relation_20 
    ADD CONSTRAINT Relation_20_PK PRIMARY KEY ( ATENCION_id_atencion, EXAMEN_id_examen ) ;

CREATE TABLE UNIDAD_ATENCION 
    ( 
     id_unidad NUMBER (4)  NOT NULL , 
     nombre    VARCHAR2 (40)  NOT NULL 
    ) 
;

ALTER TABLE UNIDAD_ATENCION 
    ADD CONSTRAINT UNIDAD_ATENCION_PK PRIMARY KEY ( id_unidad ) ;

ALTER TABLE ATENCION 
    ADD CONSTRAINT ATENCION_ESPECIALIDAD_FK FOREIGN KEY 
    ( 
     ESPECIALIDAD_id_especialidad
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     id_especialidad
    ) 
;

ALTER TABLE ATENCION 
    ADD CONSTRAINT ATENCION_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_id_persona
    ) 
    REFERENCES MEDICO 
    ( 
     id_persona
    ) 
;

ALTER TABLE ATENCION 
    ADD CONSTRAINT ATENCION_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_id_persona
    ) 
    REFERENCES PACIENTE 
    ( 
     id_persona
    ) 
;

ALTER TABLE CITA_AGENDA 
    ADD CONSTRAINT CITA_AGENDA_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_id_persona
    ) 
    REFERENCES MEDICO 
    ( 
     id_persona
    ) 
;

ALTER TABLE CITA_AGENDA 
    ADD CONSTRAINT CITA_AGENDA_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_id_persona
    ) 
    REFERENCES PACIENTE 
    ( 
     id_persona
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_REGION_FK FOREIGN KEY 
    ( 
     REGION_id_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_AFP_FK FOREIGN KEY 
    ( 
     AFP_id_afp
    ) 
    REFERENCES AFP 
    ( 
     id_afp
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_ESPECIALIDAD_FK FOREIGN KEY 
    ( 
     ESPECIALIDAD_id_especialidad
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     id_especialidad
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_INSTITUCION_SALUD_FK FOREIGN KEY 
    ( 
     INSTITUCION_SALUD_id_institucion_salud
    ) 
    REFERENCES INSTITUCION_SALUD 
    ( 
     id_institucion_salud
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_UNIDAD_ATENCION_FK FOREIGN KEY 
    ( 
     UNIDAD_ATENCION_id_unidad
    ) 
    REFERENCES UNIDAD_ATENCION 
    ( 
     id_unidad
    ) 
;

ALTER TABLE ORDEN_EXAMEN_ITEM 
    ADD CONSTRAINT ORDEN_EXAMEN_ITEM_ATENCION_FK FOREIGN KEY 
    ( 
     ATENCION_id_atencion
    ) 
    REFERENCES ATENCION 
    ( 
     id_atencion
    ) 
;

ALTER TABLE ORDEN_EXAMEN_ITEM 
    ADD CONSTRAINT ORDEN_EXAMEN_ITEM_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_id_persona
    ) 
    REFERENCES MEDICO 
    ( 
     id_persona
    ) 
;

ALTER TABLE ORDEN_EXAMEN_ITEM 
    ADD CONSTRAINT ORDEN_EXAMEN_ITEM_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_id_persona
    ) 
    REFERENCES PACIENTE 
    ( 
     id_persona
    ) 
;

ALTER TABLE PAGO_ATENCION 
    ADD CONSTRAINT PAGO_ATENCION_ATENCION_FK FOREIGN KEY 
    ( 
     ATENCION_id_atencion
    ) 
    REFERENCES ATENCION 
    ( 
     id_atencion
    ) 
;

ALTER TABLE PERSONA 
    ADD CONSTRAINT PERSONA_COMUNA_FK FOREIGN KEY 
    ( 
     COMUNA_id_comuna
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna
    ) 
;

ALTER TABLE Relation_17 
    ADD CONSTRAINT Relation_17_EXAMEN_FK FOREIGN KEY 
    ( 
     EXAMEN_id_examen
    ) 
    REFERENCES EXAMEN 
    ( 
     id_examen
    ) 
;

--  ERROR: FK name length exceeds maximum allowed length(30) 
ALTER TABLE Relation_17 
    ADD CONSTRAINT Relation_17_ORDEN_EXAMEN_ITEM_FK FOREIGN KEY 
    ( 
     ORDEN_EXAMEN_ITEM_id_item
    ) 
    REFERENCES ORDEN_EXAMEN_ITEM 
    ( 
     id_item
    ) 
;

ALTER TABLE Relation_19 
    ADD CONSTRAINT Relation_19_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_id_persona
    ) 
    REFERENCES MEDICO 
    ( 
     id_persona
    ) 
;

ALTER TABLE Relation_19 
    ADD CONSTRAINT Relation_19_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_id_persona
    ) 
    REFERENCES PACIENTE 
    ( 
     id_persona
    ) 
;

ALTER TABLE Relation_20 
    ADD CONSTRAINT Relation_20_ATENCION_FK FOREIGN KEY 
    ( 
     ATENCION_id_atencion
    ) 
    REFERENCES ATENCION 
    ( 
     id_atencion
    ) 
;

ALTER TABLE Relation_20 
    ADD CONSTRAINT Relation_20_EXAMEN_FK FOREIGN KEY 
    ( 
     EXAMEN_id_examen
    ) 
    REFERENCES EXAMEN 
    ( 
     id_examen
    ) 
;



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            17
-- CREATE INDEX                             1
-- ALTER TABLE                             36
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   2
-- WARNINGS                                 0
