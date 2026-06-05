//JCONTAS JOB 'JOB CONTAS',CLASS=A,MSGCLASS=X,
//             MSGLEVEL=(1,1),REGION=4096K
//*
//* ------------------------------------------------------------
//* STEP 1 - ORDENAR O ARQUIVO DE CONTAS POR AGENCIA
//* ------------------------------------------------------------
//SORT001  EXEC PGM=SORT
//SORTLIB  DD DSN=SYS1.SORTLIB,DISP=SHR
//SYSOUT   DD SYSOUT=*
//SORTIN   DD DSN=HERC01.CONTAS.TXT,DISP=SHR
//SORTOUT  DD DSN=&&CNTORD,DISP=(NEW,PASS),
//             UNIT=SYSDA,SPACE=(TRK,(1,1)),
//             DCB=(RECFM=FB,LRECL=54,BLKSIZE=2700)
//SYSIN    DD *
  SORT FIELDS=(39,4,CH,A)
/*
//*
//* ------------------------------------------------------------
//* STEP 2 - EXECUTAR O PROGRAMA COBOL
//* ------------------------------------------------------------
//RUNCOB   EXEC PGM=ESTAT99
//STEPLIB  DD DSN=HERC01.LOADLIB,DISP=SHR
//CONTASIN DD DSN=&&CNTORD,DISP=(OLD,DELETE),
//             DCB=(RECFM=FB,LRECL=54,BLKSIZE=2700)
//SYSOUT   DD SYSOUT=*
//SYSUDUMP DD SYSOUT=*
//