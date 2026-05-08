#!/usr/bin/env python3
"""
Script de diagnóstico para AutoSubReTimer
Ejecuta Fase0 con manejo completo de errores
"""

import sys
import os
import traceback

# Agregar el directorio del script al path
script_dir = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, script_dir)

try:
    print("=" * 60)
    print("🔧 DIAGNÓSTICO - AutoSubReTimer Fase 0")
    print("=" * 60)
    
    # Verificar Python version
    print(f"\n✓ Python version: {sys.version}")
    print(f"✓ Ejecutándose desde: {script_dir}")
    
    # Intentar importar las librerías necesarias
    print("\n📦 Verificando dependencias...")
    
    try:
        import pysrt
        print("  ✓ pysrt: OK")
    except ImportError as e:
        print(f"  ✗ pysrt: FALTA - {e}")
        sys.exit(1)
    
    try:
        import tkinter
        print("  ✓ tkinter: OK")
    except ImportError as e:
        print(f"  ✗ tkinter: FALTA - {e}")
        sys.exit(1)
    
    try:
        import re
        print("  ✓ re: OK")
    except ImportError as e:
        print(f"  ✗ re: FALTA - {e}")
        sys.exit(1)
    
    # Intentar importar Fase0
    print("\n🔍 Cargando Fase0.py...")
    from Scripts.Migliora_il_Timing_Dei_Sub import Fase0
    print("  ✓ Fase0.py cargado exitosamente")
    
    # Intentar crear la instancia
    print("\n🚀 Creando instancia de SubtitleProcessor...")
    processor = Fase0.SubtitleProcessor()
    print("  ✓ SubtitleProcessor creado exitosamente")
    
    # Ejecutar el proceso
    print("\n▶ Iniciando proceso Fase0...")
    processor.run()
    
    print("\n✅ ¡Proceso completado exitosamente!")
    print("=" * 60)
    
except Exception as e:
    print(f"\n❌ ERROR ENCONTRADO:")
    print("=" * 60)
    print(traceback.format_exc())
    print("=" * 60)
    sys.exit(1)
