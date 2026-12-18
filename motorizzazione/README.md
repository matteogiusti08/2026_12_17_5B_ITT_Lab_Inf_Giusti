# Database Motorizzazione

## Descrizione
Il progetto consiste nella progettazione e realizzazione di un database per la gestione della motorizzazione.

Il database permette di gestire le persone, le automobili e lo storico delle proprietà dei veicoli.

## Schema logico

```mermaid
erDiagram
    Persona ||--o{ Proprieta : possiede
    Automobile ||--|{ Proprieta : riguarda

    Persona {
        bigint idPersona PK
        char codiceFiscale UK
        varchar nome
        varchar cognome
        date dataNascita
    }

    Automobile {
        bigint idAutomobile PK
        varchar targa UK
        char telaio UK
        varchar marca
        varchar modello
        year annoImmatricolazione
    }

    Proprieta {
        bigint idProprieta PK
        bigint idPersona FK
        bigint idAutomobile FK
        date dataIniziale
        date dataFinale
    }
```

## Risultato della query 1

La prima query mostra i proprietari attuali delle automobili.

## Correzione della chiave primaria di Proprieta

1. ERDPlus proponeva una chiave primaria composta da idPersona e idAutomobile.
2. Questa soluzione non permetteva di registrare più periodi di proprietà della stessa automobile da parte della stessa persona.
3. Abbiamo quindi introdotto idProprieta come chiave primaria e una chiave UNIQUE composta da idPersona, idAutomobile e dataIniziale.