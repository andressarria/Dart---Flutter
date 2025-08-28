import 'dart:io';

/// - Demuestra diferentes escenarios de consumo semanal de datos en MB.
/// - Calcula el promedio diario de consumo para cada escenario.
/// - Determina si el consumo mensual estimado excede un plan de 5GB.
/// - Estima cuántos días duraría el plan con ese ritmo de consumo.

void main() {
  // Definir el límite de datos del plan (5 GB en MB)
  const int planMensualMB = 5 * 1024; // 5120 MB
  const int diasDelMes = 30;

  print("=== Calculadora de Datos Móviles (Plan de 5 GB) ===");
  print("Límite del plan: $planMensualMB MB (5 GB)");

  // Diferentes escenarios de consumo semanal para probar
  List<double> consumosSemanales = [
    500.0,  // Escenario 1: Consumo bajo
    1000.0, // Escenario 2: Consumo moderado
    1500.0, // Escenario 3: Consumo alto
    2000.0, // Escenario 4: Consumo muy alto (más cerca del límite)
    100.0   // Escenario 5: Consumo muy bajo
  ];

  for (int i = 0; i < consumosSemanales.length; i++) {
    double consumoSemanal = consumosSemanales[i];
    print("\n--- Escenario ${i + 1} (Consumo Semanal: ${consumoSemanal.toStringAsFixed(2)} MB) ---");

    // Cálculo del promedio diario
    double promedioDiario = consumoSemanal / 7;

    // Estimación del consumo mensual (suponiendo mismo ritmo cada semana)
    double consumoMensualEstimado = promedioDiario * diasDelMes;

    // Determinar si excede el plan
    bool excedePlan = consumoMensualEstimado > planMensualMB;

    // Calcular cuántos días duraría el plan con ese consumo diario
    // Asegurarse de que promedioDiario no sea cero para evitar división por cero
    double diasDisponibles = promedioDiario > 0 ? planMensualMB / promedioDiario : double.infinity;

    print("Promedio diario de consumo: ${promedioDiario.toStringAsFixed(2)} MB");
    print("Consumo mensual estimado: ${consumoMensualEstimado.toStringAsFixed(2)} MB");

    if (excedePlan) {
      print("Advertencia: Con este consumo, excederá el plan de 5 GB.");
    } else {
      print("Buen trabajo: Con este consumo, no excederá el plan.");
    }

    if (diasDisponibles == double.infinity) {
      print("Si mantiene este consumo, su plan le durará indefinidamente (consumo diario cero).");
    } else {
      print("Si mantiene este consumo, su plan le durará aproximadamente "
            "${diasDisponibles.toStringAsFixed(0)} días.");
    }
  }
}
