# 🚀 Algorithms Pure — Ballerina

Implementaciones de la [Fase 1 — Algoritmos Puros](https://yorche3.github.io/programming_languages/ROADMAP/#fase-1--algoritmos-puros--algorithms-pure-) en **Ballerina**: algoritmos sobre arrays y estructuras enlazadas elementales con indicadores de fallo compatibles y sin excepciones.

---

## 📁 Estructura / Structure

```text
algorithms/
├── naive_sort/                 # 05_Naive_Sort
│   ├── naive_sort.bal
│   ├── Ballerina.toml
│   ├── tests/
│   │   └── lib_test.bal
│   └── README.md
├── data_structures_basics/     # 06_Data_Structures_Basics
│   ├── data_structures_basics.bal
│   ├── Ballerina.toml
│   ├── Dependencies.toml
│   ├── tests/
│   │   └── lib_test.bal
│   └── README.md
├── data_structures_advanced/   # 07_Data_Structures_Advanced
│   ├── data_structures_advanced.bal
│   ├── Ballerina.toml
│   ├── Dependencies.toml
│   ├── tests/
│   │   └── lib_test.bal
│   └── README.md
├── efficient_sort/              # 08_Efficient_Sort
│   ├── efficient_sort.bal
│   ├── Ballerina.toml
│   ├── Dependencies.toml
│   ├── tests/
│   │   └── lib_test.bal
│   └── README.md
└── distributed_sort/            # 09_Distributed_Sort
    ├── distributed_sort.bal
    ├── Ballerina.toml
    ├── Dependencies.toml
    ├── tests/
    │   └── lib_test.bal
    └── README.md
```

---

## 📖 Módulos / Modules

| Módulo | Especificación | Enfoque | Tests | Estado |
|--------|---------------|---------|-------|--------|
| [`naive_sort/`](naive_sort/) | [05_Naive_Sort](https://yorche3.github.io/programming_languages/core/algorithms/05_Naive_Sort/) | `bal test` (paquete) | 3 | ✅ |
| [`data_structures_basics/`](data_structures_basics/) | [06_Data_Structures_Basics](https://yorche3.github.io/programming_languages/core/algorithms/06_Data_Structures_Basics/) | `bal test` (paquete) | 4 | ✅ |
| [`data_structures_advanced/`](data_structures_advanced/) | [07_Data_Structures_Advanced](https://yorche3.github.io/programming_languages/core/algorithms/07_Data_Structures_Advanced/) | `bal test` (paquete) | 23 | ✅ |
| [`efficient_sort/`](efficient_sort/) | [08_Efficient_Sort](https://yorche3.github.io/programming_languages/core/algorithms/08_Efficient_Sort/) | `bal test` (paquete) | 14 | ✅ |
| [`distributed_sort/`](distributed_sort/) | [09_Distributed_Sort](https://yorche3.github.io/programming_languages/core/algorithms/09_Distributed_Sort/) | `bal test` (paquete) | 7 | 🔧 Implementado / Implemented (cierre pendiente / close pending) |
| `searching` | [10_Searching](https://yorche3.github.io/programming_languages/core/algorithms/10_Searching/) | — | — | 📋 |

> **ES:** `naive_sort`, `data_structures_basics`, `data_structures_advanced` y `efficient_sort` son las implementaciones homologadas de esta fase en Ballerina. Los módulos restantes siguen el orden de la numeración canónica `09_` a `10_`.
> **EN:** `naive_sort`, `data_structures_basics`, `data_structures_advanced` and `efficient_sort` are the standardized implementations of this phase in Ballerina. The remaining modules follow the canonical numbering from `09_` to `10_`.

---

## ▶️ Siguiente / Next

👉 Continúa con [`efficient_sort`](efficient_sort/README.md).<br>
👉 Continue with [`efficient_sort`](efficient_sort/README.md).

### 🌐 Otras implementaciones / Other implementations

Este proyecto también está implementado en otros lenguajes. Explora el [repositorio principal](https://github.com/yorche3/programming_languages) para ver todas las versiones.

---

*[← Volver a Core](../README.md)*
