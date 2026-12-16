F90=gfortran 
FFLAGS= -O0 -g -Wall -fcheck=all
EXE=run

all :: $(EXE)

$(EXE) : parametres.o objet.o conversion.o rotation.o main.o 
	$(F90) -o $@ $^

parametres.o : parametres.f90 
	$(F90) $(FFLAGS) -c $< 

objet.o : objet.f90 parametres.o 
	$(F90) $(FFLAGS) -c $< 

conversion.o : conversion.f90 parametres.o objet.o 
	$(F90) $(FFLAGS) -c $< 

rotation.o : rotation.f90 parametres.o objet.o conversion.o
	$(F90) $(FFLAGS) -c $< 

main.o : main.f90 parametres.o objet.o conversion.o rotation.o 
	$(F90) $(FFLAGS) -c $<

clear :
	rm -f *.o *.mod $(EXE)
