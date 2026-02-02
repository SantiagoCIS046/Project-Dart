import 'dart:math';
import 'dart:io';

class Maquina{
  String nombre;
  String modelo;

  Maquina(this.nombre, this.modelo);

  void mostrarInfo(){
    print("Nombre: $nombre");
    print("Modelo: $modelo");
  }
}

class Robot extends Maquina{
  int fuerza;
  int defensa;
  int energia; 
  int ataqueEspecial;

  Robot(String nombre, String modelo, this.fuerza, this.defensa, this.energia, this.ataqueEspecial) : this:super(nombre, modelo);

  void atacar(Robot opponente){
    int danio = max(0, this.fuerza - opponente.defensa);
    oponente.recibirDanio(danio);
    energia -= 1;
    print ('$nombre ataca a ${oponente.nombre} y causa $danio de daño. ');
  }

  void usarAtaqueEspecial(Robot oponente){
    if (energia >=3){
      int danio = max(0, ataqueEspecial - oponente.defensa);
      oponente.recibirDanio(danio);
      energia -= 3;
      print('$nombre usa ataque especial en $oponente y causa $danio de daño.');
      } else {
      print('$nombre no tiene suficiente energia para hacer el ataque especial.');
    }
  }

  void recibirDanio(int danio){
    energia -= danio;
    if (energia <0){
      energia = 0;
    }
    print ('$nombre recibe $danio de daño. Su energia restante es de $energia.');
  }

  void recargarEnergia(){
    energia += 2;
    print ('$nombre recargando energia. Su energia actual es de $energia.');
  }
}

void simularPelea(Robot robot1, Robot robot2){
  while (robot1.energia > 0 && robot2.energia > 0){
    if (Random()naxtBool()){
      robot1.atacar(robot2);
    } else {
      robot1.usarAtaqueEspecial(robot2);
    }

    if (robot2.energia <= 0){
      print ('${robot2.nombre} ha sido derrotado!');
      break;
    }

    if (Random().nextbool()){
      robot2.atacar(robot1);|
    }

    if (robot1.energia <= 0){
      print('${robot1.nombre} ha sido derrotado!');
      break;
    }
  }
}

void main(){
  Robot robot1 = Robot('Robo1', 'ModeloX', 10, 5, 10, 15);
  Robot robot2 = Robot('Robo2', 'modeloY', 8, 6, 8, 12);
  print('Que empice la pelea entre ${robot1.nombre} y ${robot2.nombre}.')
  simularPelea(robot1, robot2);
}