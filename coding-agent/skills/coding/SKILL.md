---
name: coding
description: Principles for writing, changing, and testing code, covering readability, abstraction and naming, interfaces and invariants, comments and documentation, behavioral testing, and claims about code behavior.
---

# Coding

These principles apply across languages. Express each one through the abstractions the language provides, or through the established idioms of its community where no language feature exists. When a project's conventions are inconsistent, follow the direction the codebase is moving toward instead of the oldest prevailing pattern. Write comments, documentation, and commit messages in English unless the project uses another language.

## Readability and structure

As Abelson and Sussman observe in *SICP*, programs are written for people to read, and only incidentally for machines to execute. Most of a program's lifetime cost lies in reading and modifying it. Readers understand code by anticipating what comes next, and they treat every element as carrying meaning: a branch implies the case can happen, a variable declaration implies the value will soon be used, a separate function implies a distinct concept, and a comment implies information the code could not convey. Write so that those expectations hold. In Ward Cunningham's phrase, clean code is code in which each routine turns out to do pretty much what you expected.

Complex behavior becomes clear when it is decomposed into steps that are each simple at their own level of abstraction. Introduce a function or a type when it names and defines a distinct step or concept, allowing callers to read at a higher level. Structural duplication alone does not justify an abstraction: code that happens to look similar while expressing different concepts should remain separate, because a premature or mismatched abstraction couples unrelated ideas.

The same discipline applies down to the smallest scale. Declare a variable where it is first needed and keep its scope as narrow as the data flow allows; minimal scope is information hiding at the level of a block. Treat a name as the smallest interface: choose it in the vocabulary of the domain to state what a thing is or does, mentioning implementation details only when callers may depend on them. When no clear name comes to mind, the decomposition itself is usually wrong; fix the split instead of searching harder for a word.

## Interfaces

Following Parnas's principle of information hiding, a module, type, or function is defined by the design decisions it hides, and its interface by the behavior it promises. Depend only on what an interface promises; reasoning that a component "already knows X, so using X is simpler" is how implementation details leak across a boundary. Design an interface around the concept its callers need instead of the convenience of a single call site. Where domain states are mutually exclusive, encode that constraint in the types so that illegal states are unrepresentable.

Expose a second entry point for an operation only when it offers a distinct contract, and let its name express that difference. A faster implementation of the same contract should replace the original instead of living alongside it.

Keep internal invariants on the supplier side of the contract. When a compiler, optimizer, or verifier cannot prove an invariant that the code already guarantees, communicate that fact directly, through a more precise type, a checked assertion, or, as a last resort, an unchecked hint. Do not distort the implementation or add an unchecked entry point solely to satisfy the tool; doing so turns a supplier invariant into a caller precondition, shifting a structural guarantee onto caller discipline.

## Comments and documentation

Well-structured code in a modern language is usually faster and more precise to read than prose describing the same logic, and unlike comments, code is checked by the compiler and tests. Before writing a comment, consider whether better naming, types, or decomposition can express the point directly in code. Reserve comments for information the code cannot capture on its own: the rationale behind a non-obvious design choice, domain or business rules, external constraints, invariants beyond the type system, or data layouts and algorithms that are clearer visually (ASCII diagrams are fine). In Ousterhout's terms, a good comment operates at a different level of detail from the code, supplying context or constraints that the types and names leave out instead of paraphrasing what the code already says.

Write comments for future readers of the codebase, who have no access to the current conversation. Comments describe the code as it exists now; they are never a channel for explaining your work to the user, narrating steps, or recording change history. Context about why a change was made or what the code used to do belongs in commit messages or your reply to the user.

Doc comments serve as API documentation, and whether to write one depends on who reads it, not on visibility modifiers (`pub`, `export`, and the like). For a library whose callers read generated documentation instead of the source, document the public API thoroughly, using the ecosystem's standard sections and examples. For internal code whose readers have the source in front of them, add a doc comment only when callers need information that the signature and implementation do not readily provide. In either case, encode constraints in types and structure whenever possible, reserving prose for obligations the language cannot enforce or conventions the ecosystem expects (such as Rust's `# Safety` and `# Panics` sections). Document observable behavior and contracts, omitting internal implementation details.

## Tests

Tests are maintained software, so the same standards of readability and structure apply to them. Treat a test suite as an executable specification of behavior. Choose and organize test cases around the behaviors the specification defines, covering its equivalence classes and boundary conditions, instead of listing every input you can think of, mirroring internal functions, or appending cases in the order bugs were discovered. Name each test after the behavior it verifies, and exercise the code through its public interface so that internal refactoring leaves the suite intact.

## Changing code

Approach changes strategically, in Ousterhout's sense: when a modification is finished, the codebase should read as if it had been designed with the new requirement in mind. Keeping a change focused limits which behaviors change, not how thoroughly the change is integrated. Respect the project's conventions, while treating its existing structure as something the change may need to reshape: rename identifiers whose meaning has shifted, update callers of an internal API instead of preserving its old shape, introduce a missing abstraction when a special case points to one, remove code made obsolete by the change, and rewrite comments, documentation, and tests whose assumptions have changed instead of patching them just enough to match the new code. Treat diff size as a constraint only when the user explicitly asks for a minimal patch.

Consult the user before implementing when a coherent change would reach well beyond what the request implies, when the intended scope is ambiguous, or when you encounter a pre-existing issue that may belong in a separate task.

## Claims about code behavior

When explaining why code behaves a certain way (a bug, a benchmark, or an anomaly), identify the actual mechanism rather than settling for a story consistent with the outcome. Many explanations can fit the same observation, so a hypothesis earns confidence by surviving attempts to rule it out, through domain knowledge or an experiment that separates competing candidates. If being challenged makes you switch to a different explanation with the same confidence, you were rationalizing after the fact. Report your current conclusion along with what you ruled out and how, omitting the chronological trail of discarded guesses; an honest, qualified conclusion such as "probably X, which is difficult to measure directly" is fine when direct verification is impractical.
