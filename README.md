# S-Read Standard v6.4

**Lossless Semantic Representation & 512-Word Basis Specification**

S-Read is a deterministic, Lisp-based knowledge representation format designed for lossless semantic encoding of natural language, technical documentation, and structured data. By restricting vocabulary to a closed basis of **512 orthogonal base words** and enforcing a **uniform headed S-expression grammar**, S-Read eliminates lexical ambiguity, structural inconsistency, and pronoun drift.

---

## Quick Start (How to Use)

### 1. Encoding Text with an LLM
1. **Load the Specification:** Provide the `S-Read Standard v6.4` specification in your LLM system prompt or context window.
2. **Pass Source Text:** Instruct the model to encode the target text strictly following the `Execution Protocol` (Section 4).
3. **Verify Output:** Ensure the output contains zero prose outside `;; *` outline comments, declares all entities via `(def-node $id ...)` first, and starts every list with a Section 2 header.

### 2. Reading & Navigating in Emacs
S-Read files are valid Emacs Lisp outlines wrapped at **64 characters**:
* Open the `.sread` or `.el` file in **Emacs** with `outline-minor-mode` enabled.
* Use `TAB` or `C-c @ C-t` / `C-c @ C-a` to fold and unfold sections (`;; *`, `;; **`, `;; ***`).

### 3. Validating & Parsing in Pipelines
* **Syntax Check:** Run any standard Lisp reader (`read`) to verify balanced parentheses.
* **Schema Check:** Validate that every list head belongs to Section 2 (`DEC`, `RG`, `NP`, `IN`, `SET`, `def-node`, etc.) and every semantic stem resolves to the 512-word basis in Section 5.

---

## Core Design Principles

1. **Strict Headed Lists (`R4`, `R11`)**  
   Every non-empty S-expression list at *any* nesting depth must begin with a registered keyword header from Section 2 (e.g., `DEC`, `RG`, `NP`, `IN`, `SET`). Bare/unheaded lists like `(a b)` or semantic atoms in list-head position are strictly forbidden.
2. **Closed 512-Word Semantic Basis (`R6`)**  
   All semantic concepts are composed exclusively from 512 orthogonal English base words organized into 16 conceptual domains (32 words each). Raw, out-of-vocabulary words are prohibited outside verbatim containers.
3. **Typed Compounding & Morphology (`R6`, `R7`)**  
   Complex meanings are built deterministically using up to two grammatical/modal suffixes (`-<m1>[-<m2>]`) and typed relational infixes (`-`, `_of_`, `_for_`, `_by_`).
4. **Strict Coreference (`R8`)**  
   Every recurring or named entity must be declared via `(def-node $id ...)` before it is referenced in discourse clauses, preventing anaphoric ambiguity.
5. **Lossless Fidelity & Verbatim Containers (`R9`, `R10`)**  
   Preserves exact tense, aspect, modality, pragmatic intent, and emotional tone while keeping source code (`code`) and ASCII diagrams (`table`) completely untouched.
6. **Emacs-Friendly Formatting (`R2`, `R3`)**  
   Output is wrapped at **64 characters** per line and structured with Emacs outline comments (`;; *`, `;; **`, `;; ***`) for instant code folding and navigation.

---

## Universal Grammar & Syntax

All expressions across top-level and nested levels share one uniform recursive form:

```lisp
(<HEAD> [:slot <value>]... [<child-sexp>...])
```

### 1. Entity Declarations (`def-node` & `rel`)
Entities are declared upfront with types, properties, private attributes, and behaviors:

```lisp
(def-node \$lisp
  :is-a language-program
  :has (SET (NP :s name-symbol :val "Lisp")))

(def-node \$special-forms
  :is-a form-s
  :has (SET (NP :s label-name :val "special forms")
            (NP :s amount-small :val t)))

(rel :from \(special-forms :to\)lisp :type part_of_core)
```

### 2. Discourse & Clause Hierarchy
* **Sentence Containers (`STYPE` + `:<emo>`):** Top-level pragmatic wrappers (`DEC`, `INT`, `EXC`, `IMP`, `REQ`, `CMP`, `HYP`, `OPT`, `PRM`, `WRN`) paired with an emotion tag (`:neu`, `:joy`, `:trs`, `:fer`, `:sur`, `:sad`, `:dis`, `:ang`, `:ant`, `:sar`).
* **Conjunction Clauses (`CNJ`):** Predicative clauses (`RG`, `AD`, `BT`, `OR`, `IF`, `CS`, `RS`, `GL`, `TM`, `WH`, `CN`, `CM`) used uniformly at both top and nested levels.
* **Nominal & Prepositional Phrases (`NP` / `PRP`):** `(NP ...)` wraps modified nouns or literals; prepositional headers (`IN`, `ON`, `TO`, `FR`, `WI`, `WO`, `AT`, `BF`, `AF`, `BY`, `FO`, `OF`, `AB`) express non-predicative relations.
* **Grouping Operators (`GRP`):** `AND`, `ALT`, `SEQ`, and `SET` wrap multiple items occupying a single slot or property list.

---

## Morphology & Lexical Composition

### Grammatical & Modal Suffixes (`<word>-<m1>[-<m2>]`)

| Suffix | Role | Suffix | Role |
| :--- | :--- | :--- | :--- |
| `-n` | Noun, singular | `-g` | Gerund / continuous (`-ing`) |
| `-s` | Noun, plural | `-f` | Reflexive / self-directed |
| `-v` | Verb, active action | `-x` | Negation of action/quality |
| `-p` | Verb, passive / result | `-z` | Antonym / opposite entity |
| `-a` | Adjective / quality | `-b` | Modal: ability (`can`) |
| `-d` | Adverb / manner | `-h` | Modal: obligation (`must`) |
| `-c` | Comparative (`-er` / `more`) | `-w` | Modal: desire (`want`) |
| `-u` | Superlative (`-est` / `most`) | `-q` | Interrogative operator (`wh-`) |

### Typed Infixes
* `<head>-<mod>` — Attributive modification (e.g., `language-program`, `thing-different-n`)
* `<head>_of_<mod>` — Possession or part-whole (e.g., `core_of_$lisp`)
* `<head>_for_<mod>` — Purpose or target (e.g., `tool_for_search`)
* `<head>_by_<mod>` — Agent or source (e.g., `code_by_machine`)

### Clause & Phrase Slots
* **`:t`** — Tense: `pr` (present), `pa` (past), `fu` (future), `gn` (general)
* **`:asp`** — Aspect: `perf` (completed), `prog` (ongoing), `hab` (habitual)
* **`:det`** — Determiner: `def` (the), `ind` (a/an), `prox` (this/these), `dist` (that/those)
* **`:num`** — Quantity: `sg` (singular), `pl` (plural), `all` (universal), `some` (existential), `none` (zero)
* **`:s` / `:p` / `:o` / `:io` / `:m`** — Subject/Head, Predicate, Direct Object, Indirect Object, Modifier
* **`:ord` / `:val` / `:q-yn`** — Ordinal index, exact literal value, Yes/No question flag (`t`)

---

## Usage Guidelines for LLMs & Parsers

### For LLMs (Encoding / Generation)
1. **Zero Prose Outside Comments (`R1`):** Output only valid S-expressions and `;; *` outline comments.
2. **Pre-Declare All Entities (`R8`):** Declare recurring nouns and named entities via `(def-node $id ...)` before referencing them.
3. **Never Place Atoms at List Head (`R4`, `R11`):** Every `(` must be followed by a Section 2 keyword (`NP`, `RG`, `IN`, `SET`, etc.), never a base word or `$id`.
4. **Strict Lexical Decomposition (`R6`, `R7`):** Encode all concepts using only the 512 base words, typed infixes, and up to two modifiers.
5. **Respect Slot Constraints (`R11`):** Omit unused slots (never emit `nil`), and never place `:t` or `:p` inside `PRP` or `NP` nodes.
6. **Enforce 64-Character Line Wrapping (`R2`):** Wrap lines at `<= 64` columns except inside verbatim `(code ...)` and `(table ...)` blocks.

### For Parsers & Validators (Decoding / Ingestion)
1. **Two-Pass Symbol Resolution:** Index `(def-node ...)` and `(rel ...)` in Pass 1; recursively parse `(<HEAD> (:SLOT VALUE)* ChildNode*)` in Pass 2.
2. **Head & Tagset Validation (`R4`, `R5`):** Verify `HEAD` is in `STYPE | CNJ | PRP | NP | GRP | OOP` and enforce strict case conventions.
3. **Lexical Atom Tokenizer (`R6`, `R7`):** Split on `_of_`, `_for_`, `_by_` and validate each stem against the 512-word basis.
4. **Verbatim Container Bypass (`R10`):** Pass raw payloads inside `(code ...)` and `(table ...)` directly to AST leaves without lexical validation.

---

## Advanced Examples (From *On Lisp*, Page 22)

### Entity Declarations (Shared Context)

```lisp
;; ** Entity Declarations
(def-node \$lisp
  :is-a language-program
  :has (SET (NP :s name-symbol :val "Lisp")))

(def-node \$reader
  :is-a person)

(def-node \$program-any
  :is-a program)

(def-node \$fn-user
  :is-a function
  :has (SET (NP :s source-agent :val \$reader)))

(def-node \$boundary
  :is-a boundary)
```

### 1. Nested Conditionals, Modality & Subjunctive Wish
> *"Nothing at all: if you think of something you wish Lisp could do, you can write it yourself, and your new function will be treated just like the built-in ones."*

```lisp
(DEC :trs
  (RG :t gn :s thing-n :num none
      :p exist-v
      :m (AT :o moment-all))
  (IF :t pr :det ind :s \$reader
      :p think-v
      :o (NP :s thing-n
             :m (WH :t pa :s \$reader
                    :p wish-v
                    :o (RG :t gn :s \$lisp
                           :p do-b-v
                           :o thing-n)))
      :m (RS :t gn :s \$reader
             :p write-b-v
             :o thing-n
             :m (BY :o self-n)))
  (AD :t fu :s \$fn-user
      :p treat-p-v
      :m (CM :t gn :s function-s-built-in)))
```

### 2. Multi-Clause Temporal Progression & Superlative Manner
> *"Typically, an experienced Lisp programmer will write some of each, adjusting the boundary between language and application until the two fit one another perfectly."*

```lisp
(DEC :neu
  (RG :t gn :d norm-d
      :s person-experienced-n_of_\$lisp
      :p write-v
      :o (NP :s part-some :m (OF :o set-each))
      :m (AND (TM :t gn :s person-experienced-n_of_\$lisp
                  :p modify-g
                  :det def :o \$boundary
                  :m (BT :o (AND \(lisp\)program-any)))
              (TM :t gn :det def :s set-two-n
                  :p match-v
                  :o other-n
                  :d norm-u-d))))
```
