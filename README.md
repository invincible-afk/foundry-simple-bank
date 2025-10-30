# 🏦 SimpleBank - Foundry Smart Contract

Sistema bancario descentralizado simple implementado en Solidity usando Foundry.

## 📋 Características

- ✅ Depósito de ETH
- ✅ Retiro de ETH con validaciones
- ✅ Seguimiento de balances por usuario
- ✅ Sistema de eventos completo
- ✅ Suite de tests exhaustiva (100% coverage)

## 🛠️ Stack Tecnológico

- **Solidity** ^0.8.13
- **Foundry** (Forge, Cast, Anvil, Chisel)
- **forge-std** para testing

## 🚀 Instalación y Uso
```bash
# Clonar el repositorio
git clone https://github.com/TU_USUARIO/my-dApp.git
cd my-dApp

# Instalar dependencias
forge install

# Compilar contratos
forge build

# Ejecutar tests
forge test

# Ver reporte de gas
forge test --gas-report
```

## 🧪 Testing

El proyecto incluye **7 tests completos**:
```bash
✅ test_Deposit - Depósito básico
✅ test_MultipleDeposits - Múltiples usuarios
✅ test_Withdraw - Retiro exitoso
✅ test_CannotWithdrawMoreThanBalance - Validación de balance
✅ test_CannotDepositZero - Validación de monto
✅ test_DepositEmitsEvent - Verificación de eventos
✅ testFuzz_Deposit - Fuzz testing (256 runs)
```

**Ejecutar con verbosidad:**
```bash
forge test -vv
```

## 📊 Gas Report

| Función | Gas Promedio | Gas Min | Gas Max |
|---------|--------------|---------|---------|
| deposit() | 67,306 | 21,554 | 67,546 |
| withdraw() | 34,131 | 24,181 | 44,081 |
| balances() | 2,779 | 2,779 | 2,779 |
| totalDeposits() | 2,469 | 2,469 | 2,469 |

**Deployment Cost:** 529,736 gas

## 📚 Conceptos Aplicados

- **Mappings** para almacenamiento eficiente
- **Events** para logging on-chain
- **Require statements** para validaciones
- **Payable functions** para recibir ETH
- **Call** para transferencias seguras

### Testing Avanzado
- `vm.prank()` - Simular diferentes usuarios
- `vm.deal()` - Proveer ETH para tests
- `vm.expectRevert()` - Validar errores
- `vm.expectEmit()` - Validar eventos
- **Fuzz testing** con valores aleatorios

## 📁 Estructura del Proyecto
```
my-dApp/
├── src/
│   ├── Counter.sol          # Contrato de ejemplo
│   └── SimpleBank.sol       # Contrato principal
├── test/
│   ├── Counter.t.sol
│   └── SimpleBank.t.sol     # Tests completos
├── script/
│   └── Counter.s.sol        # Scripts de deployment
├── lib/
│   └── forge-std/           # Librería estándar
└── foundry.toml             # Configuración
```

## 🎓 Aprendizaje

Este proyecto es parte de mi journey aprendiendo desarrollo blockchain con Foundry.

**Skills demostradas:**
- ✅ Smart contracts en Solidity
- ✅ Testing exhaustivo con Foundry
- ✅ Uso de cheatcodes avanzados
- ✅ Fuzz testing para edge cases
- ✅ Gas optimization awareness

## 🔜 Próximos Pasos

- [ ] Agregar sistema de intereses
- [ ] Implementar límites de retiro diario
- [ ] Crear diferentes tipos de cuenta
- [ ] Deploy en testnet
- [ ] Verificación en Etherscan

## 📄 Licencia

MIT License

## 👤 Autor

**Max Ramo**
- GitHub: [@invincible-afk](https://github.com/invincible-afk)
- Aprendiendo Web3 y Smart Contract Development

---

⭐ Si este proyecto te ayudó, dale una estrella
# Prueba de actualización
