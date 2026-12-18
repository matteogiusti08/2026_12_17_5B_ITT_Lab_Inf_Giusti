CREATE TABLE PERSONA
(
  idPersona INT NOT NULL,
  codiceFiscale INT NOT NULL,
  nome INT NOT NULL,
  cognome INT NOT NULL,
  dataNascita INT NOT NULL,
  PRIMARY KEY (idPersona)
);

CREATE TABLE AUTOMOBILE
(
  idAutomobile INT NOT NULL,
  targa INT NOT NULL,
  telaio INT NOT NULL,
  marca INT NOT NULL,
  modello INT NOT NULL,
  annoImmatricolazione INT NOT NULL,
  PRIMARY KEY (idAutomobile)
);

CREATE TABLE PROPRIETA
(
  dataIniziale INT NOT NULL,
  idProprieta INT NOT NULL,
  dataFinale INT NOT NULL,
  idPersona INT NOT NULL,
  idAutomobile INT NOT NULL,
  PRIMARY KEY (idProprieta),
  FOREIGN KEY (idPersona) REFERENCES PERSONA(idPersona),
  FOREIGN KEY (idAutomobile) REFERENCES AUTOMOBILE(idAutomobile)
);