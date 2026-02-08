# SimpleLang 🚀

SimpleLang es un lenguaje de programación minimalista diseñado para el curso de Autómatas 2. Su objetivo es proporcionar una estructura léxica y sintáctica clara, flexible y fácil de mantener, inspirada en la simplicidad de JavaScript.

## ✨ Características Principales

- **Simplicidad Primero**: Evita validaciones excesivas en la gramática para facilitar la extensibilidad.
- **Tipado Flexible**: Permite operaciones entre identificadores y números sin restricciones rígidas (estilo dinámico).
- **Precedencia Matemática**: Implementa jerarquía de operadores natural (`*` y `/` antes que `+` y `-`).
- **Estructuras de Control**: Soporte para `if`, `else`, `while`, `print` y bloques de código `{ }`.

## 🛠️ Requisitos

- **Java Development Kit (JDK)**: Para compilar y ejecutar el parser.
- **JavaCC**: Incluido en el proyecto como `javacc.jar`.

## 🚀 Cómo Empezar

### 1. Compilación Automática
Hemos incluido un script de PowerShell para automatizar el proceso:
```powershell
.\build.ps1
```

### 2. Compilación Manual
Si prefieres hacerlo manualmente:
```bash
# Generar archivos Java desde la gramática
java -cp "javacc.jar" javacc SimpleLang.jj

# Compilar los archivos Java generados
javac *.java
```

### 3. Ejecución
Para ejecutar el analizador con un archivo de prueba:
```bash
java SimpleLang test.txt
```

## 📝 Ejemplo de Código (`test.txt`)

```javascript
// Operaciones con precedencia
x = 10 + 5 * 2;
y = (x - 5) / 3;

if (x + y) {
    print(x);
    if (y) {
        print(y * 2);
    }
}
```

## 🌳 Estructura de la Gramática (Ejemplo `2 + 2`)

El lenguaje utiliza una estructura de árbol para procesar las expresiones:

```mermaid
graph TD
    EXP[Expression]
    T1[Term]
    F1[Factor]
    N1["NUMBER: 2"]
    
    PLUS["OPERATOR: +"]
    
    T2[Term]
    F2[Factor]
    N2["NUMBER: 2"]

    EXP --> T1
    T1 --> F1
    F1 --> N1
    
    EXP --> PLUS
    
    EXP --> T2
    T2 --> F2
    F2 --> N2
```

## 📂 Archivos del Proyecto

- `SimpleLang.jj`: Definición de la gramática en JavaCC.
- `build.ps1`: Script de automatización de construcción.
- `test.txt`: Programa de prueba inicial.
- `javacc.jar`: Binario de Java Compiler Compiler.