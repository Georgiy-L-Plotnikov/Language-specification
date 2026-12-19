;; * S-Read Standard v6.4 (Strict Headed-List & 512-Basis Spec)
(def-standard s-read
	      :version "6.4"
	      :lang "en"
	      :encoding "UTF-8"
	      :max-line-width 64)

;; * 1. Core Architectural Rules
(section :id 1 :title "Core Rules"
	 (rule :id R1 :name "pure-sexp"
	       :desc "Emit ONLY valid, balanced Lisp S-expressions.
Zero prose outside outline comments.")

	 (rule :id R2 :name "line-limit-64"
	       :desc "Wrap all S-expressions at 64 chars max per line.
Exception: verbatim raw blocks.")

	 (rule :id R3 :name "emacs-folding"
	       :desc "Organize hierarchy via ';; *' (L1), ';; **' (L2),
and ';; ***' (L3) outline comments.")

	 (rule :id R4 :name "strict-keyword-heads"
	       :desc "EVERY list at ANY depth MUST start with a
Section 2 operator/header. Semantic atoms (Section 5) and
$ids are STRICTLY FORBIDDEN in list-head position.")

	 (rule :id R5 :name "case-convention"
	       :desc "UPPERCASE for STYPE, CNJ, PRP, NP, and GRP
headers. lowercase for base words, modifiers, slots, and tags.")

	 (rule :id R6 :name "strict-512-basis"
	       :desc "Encode EVERY semantic word using ONLY the 512
base words from Section 5 plus up to two suffixes -<m1>[-<m2>]
from Section 2.1. Raw words FORBIDDEN.")

	 (rule :id R7 :name "typed-compounds"
	       :desc "Form complex concepts using typed infixes:
<head>-<mod> (attributive), <head>_of_<mod> (part/possessive),
<head>_for_<mod> (purpose), <head>_by_<mod> (agent/source).")

	 (rule :id R8 :name "strict-coreference"
	       :desc "Declare every entity via (def-node $id ...)
BEFORE referencing it. Maintain strict $id indexing to
prevent pronoun ambiguity.")

	 (rule :id R9 :name "lossless-fidelity"
	       :desc "Preserve exact logical emphasis, modality, tense,
aspect, and clause order. Discard only empty filler words.")

	 (rule :id R10 :name "raw-containers"
	       :desc "Preserve source code inside (code ...) and ASCII
box tables inside (table ...) completely verbatim.")

	 (rule :id R11 :name "uniform-recursive-grammar"
	       :desc "Top-level and nested expressions obey ONE
identical syntax: (<HEAD> [:slot <val>]... [<child-list>...]).
No special shorthand forms exist for nested levels."))

;; * 2. Closed Dictionary & Operators
(section :id 2 :title "Closed Dictionary"

	 ;; ** 2.1 Level 1: Grammatical Modifiers <word>-<m1>[-<m2>]
	 (dict :group "atom-modifiers"
	       (mod n :desc "Noun, singular")
	       (mod s :desc "Noun, plural")
	       (mod v :desc "Verb, active action")
	       (mod p :desc "Verb, passive / result")
	       (mod a :desc "Adjective / quality")
	       (mod d :desc "Adverb / manner")
	       (mod c :desc "Comparative degree (-er / more)")
	       (mod u :desc "Superlative degree (-est / most)")
	       (mod g :desc "Gerund / continuous (-ing)")
	       (mod f :desc "Reflexive / self-directed")
	       (mod x :desc "Negation of action or quality")
	       (mod z :desc "Antonym / opposite entity")
	       (mod b :desc "Modal: ability / can")
	       (mod h :desc "Modal: obligation / must")
	       (mod w :desc "Modal: desire / want")
	       (mod q :desc "Interrogative operator"))

	 ;; ** 2.2 OOP & Raw Pass-Through Constructs
	 (dict :group "oop-constructs"
	       (kw def-node
		   :syntax "(def-node $<id> :is-a <atom>
  :has (<GRP> ...) :priv (<GRP> ...) :does (<CNJ> ...))"
		   :role "Unified class + instance declaration.")
	       (kw rel
		   :syntax "(rel :from $<id1> :to $<id2> :type <atom>)"
		   :role "Directed graph link between entities.")
	       (kw code
		   :syntax "(code :lang <lang> <verbatim-code>)"
		   :role "Raw source code pass-through.")
	       (kw table
		   :syntax "(table :title <atom> <ascii-box-table>)"
		   :role "Raw ASCII pseudo-graphics table."))

	 ;; ** 2.3 Level 2A: Conjunction Clause Headers (CNJ)
	 (dict :group "cnj-headers"
	       (cnj RG :desc "Main independent clause")
	       (cnj AD :desc "And (clausal conjunction)")
	       (cnj BT :desc "But / however (contrast)")
	       (cnj OR :desc "Or (clausal alternative)")
	       (cnj IF :desc "If (condition)")
	       (cnj CS :desc "Because / since (cause)")
	       (cnj RS :desc "Therefore / so (result)")
	       (cnj GL :desc "In order to / so that (goal)")
	       (cnj TM :desc "When / while / after (time)")
	       (cnj WH :desc "Which / who / that (relative/participle)")
	       (cnj CN :desc "Although / despite (concession)")
	       (cnj CM :desc "As if / than (comparison)"))

	 ;; ** 2.4 Level 2B: Prepositional & Nominal Headers (PRP / NP)
	 (dict :group "phrase-headers"
	       (prp NP :desc "Nominal phrase wrapper for modified atom")
	       (prp IN :desc "In / inside")
	       (prp ON :desc "On / upon")
	       (prp UN :desc "Under / below")
	       (prp TO :desc "To / toward")
	       (prp FR :desc "From / out of")
	       (prp WI :desc "With / together with")
	       (prp WO :desc "Without")
	       (prp AT :desc "At / near / by point")
	       (prp BF :desc "Before / prior to")
	       (prp AF :desc "After / behind")
	       (prp BY :desc "By means of / via instrument")
	       (prp FO :desc "For / for the sake of / as")
	       (prp OF :desc "Of / possession / part-whole")
	       (prp AB :desc "About / regarding"))

	 ;; ** 2.5 Clause & Phrase Slots
	 (dict :group "clause-slots"
	       (slot :t    :vals (SET pr pa fu gn)
                     :desc "Tense: present, past, future, general.")
	       (slot :asp  :vals (SET perf prog hab)
                     :desc "Aspect: completed, ongoing, habitual.")
	       (slot :det  :vals (SET def ind prox dist)
                     :desc "Determiner: the, a, this, that.")
	       (slot :s    :desc "Head/Subject (atom, $id, or headed list).")
	       (slot :p    :desc "Predicate (verb or modal atom).")
	       (slot :o    :desc "Direct object.")
	       (slot :io   :desc "Indirect object / recipient.")
	       (slot :m    :desc "Modifier (PRP, NP, CNJ, or GRP list).")
	       (slot :q-yn :vals (SET t) :desc "Yes/No question.")
	       (slot :num  :vals (SET sg pl all some none)
                     :desc "Quantity.")
	       (slot :ord  :desc "Ordinal position (e.g. 1 for first).")
	       (slot :val  :desc "Exact numeric or symbolic literal."))

	 ;; ** 2.6 Level 3A: Sentence Pragmatic Headers
	 (dict :group "sentence-types"
	       (stype DEC :desc "Statement / fact")
	       (stype INT :desc "Question")
	       (stype EXC :desc "Exclamation")
	       (stype IMP :desc "Command / instruction")
	       (stype REQ :desc "Polite request")
	       (stype CMP :desc "Complaint")
	       (stype HYP :desc "Hypothesis / assumption")
	       (stype OPT :desc "Wish / dream")
	       (stype PRM :desc "Promise")
	       (stype WRN :desc "Warning / threat"))

	 ;; ** 2.7 Level 3B: Sentence Emotion Tags
	 (dict :group "emotion-tags"
	       (emo :neu :desc "Neutral / objective")
	       (emo :joy :desc "Joy / satisfaction")
	       (emo :trs :desc "Trust / approval")
	       (emo :fer :desc "Fear / anxiety")
	       (emo :sur :desc "Surprise / shock")
	       (emo :sad :desc "Sadness / regret")
	       (emo :dis :desc "Disgust")
	       (emo :ang :desc "Anger / irritation")
	       (emo :ant :desc "Anticipation / interest")
	       (emo :sar :desc "Sarcasm / irony"))

	 ;; ** 2.8 Universal Grouping & Collection Operators (GRP)
	 (dict :group "grouping-operators"
	       (grp AND :desc "Conjunctive group (A and B)")
	       (grp ALT :desc "Disjunctive group (A or B)")
	       (grp SEQ :desc "Ordered sequence of items/clauses")
	       (grp SET :desc "Unordered collection of items/props")))

;; * 3. Unified Recursive Grammar Rules
(section :id 3 :title "Grammar Rules"

	 ;; ** 3.1 Universal List Form
	 (grammar :node "universal-list"
		  :form "(<HEAD> [:slot <val>]... [<child-list>...])"
		  :rule "Every list at top or nested level starts with
a registered HEAD (STYPE, CNJ, PRP, NP, GRP, or OOP keyword).
Omit unused slots; never emit nil.")

	 ;; ** 3.2 Structural Constraints by Head Type
	 (grammar :node "sentence-container"
		  :form "([STYPE] :<emo> ([CNJ] ...) ...)"
		  :rule "Top-level discourse unit wrapping CNJ clauses.")

	 (grammar :node "cnj-clause"
		  :form "([CNJ] :t <t> :asp <a> :s <s> :p <p> :o <o> :m <m>)"
		  :rule "Used for ALL predicative clauses (main,
subordinate, or participial) at ANY nesting depth.")

	 (grammar :node "np-phrase"
		  :form "(NP :det <d> :num <n> :val <v> :s <atom> :m <m>)"
		  :rule "Used whenever a noun/literal requires slots
or modifiers. Bare atoms need no NP wrapper.")

	 (grammar :node "prp-clause"
		  :form "([PRP] :det <d> :o <obj> :m <m>)"
		  :rule "Non-predicative relational phrase. Forbids :t
and :p.")

	 (grammar :node "grouping-list"
		  :form "([GRP] <item-1> <item-2> ...)"
		  :rule "Mandatory wrapper whenever 2+ items occupy a
single slot or property container.")

	 ;; ** 3.3 Questions
	 (grammar :node "questions"
		  :rule "Use (INT :<emo> ...) with :q-yn t for yes/no
questions, or place <word>-q in the target slot for wh-queries."))

;; * 4. LLM Execution Protocol
(section :id 4 :title "Execution Protocol"
	 (step :n 1 :act "Analyze sentence syntax, modality, aspect,
and exact semantic roles without altering logical emphasis.")
	 (step :n 2 :act "Declare every entity via (def-node $id ...)
using (SET (NP ...)) for :has/:priv BEFORE referencing $id.")
	 (step :n 3 :act "Encode ALL semantic words using ONLY the
512 base words from Section 5, typed infixes (R7), and up
to two modifiers -<m1>[-<m2>] from Section 2.1.")
	 (step :n 4 :act "Enforce R4 & R11: NEVER place a base word
or $id directly after '('. Wrap modified nouns in (NP ...)
and nested predicates in ([CNJ] ...).")
	 (step :n 5 :act "Enforce <= 64 chars per line. Keep code and
ASCII tables verbatim inside (code ...) and (table ...)."))

;; * 5. Semantic Basis (512 Unique Orthogonal Words)
(def-lexicon semantic-basis
	     (SET
	      ;; ** 5.1 Ontology, Identity & Abstract Structures (32)
	      (SET
	       entity object thing element part whole system structure
	       form pattern boundary limit center surface core layer
	       space field container void point line plane volume
	       network graph hierarchy matrix node link cluster unit)
	      ;; ** 5.2 Geometry, Space & Orientation (32)
	      (SET
	       location position coordinate distance direction angle height width
	       depth length area perimeter origin destination path route
	       inside outside top bottom front back left right
	       near far parallel perpendicular symmetry balance gap overlap)
	      ;; ** 5.3 Time, Sequence & Dynamics (32)
	      (SET
	       time duration moment interval period era age frequency
	       sequence order queue stack history future present past
	       start end pause delay cycle loop rhythm phase
	       speed acceleration momentum inertia stability equilibrium change trend)
	      ;; ** 5.4 Physics, Matter & Properties (32)
	      (SET
	       matter substance mass density state solid liquid gas
	       plasma crystal particle atom molecule wave energy force
	       heat light sound electricity magnetism gravity radiation pressure
	       earth water air fire stone metal wood organic)
	      ;; ** 5.5 Physical Attributes & Measurements (32)
	      (SET
	       size weight volume temperature color shape texture smell
	       taste brightness loudness hardness sharpness wetness purity concentration
	       amount degree level scale rate ratio capacity threshold
	       self other same different whole-part excess lack norm)
	      ;; ** 5.6 Biology, Anatomy & Medicine (32)
	      (SET
	       life organism cell tissue organ brain heart lung
	       blood nerve muscle bone skin gene protein virus
	       bacteria immunity disease symptom pain injury wound fever
	       health diagnosis therapy medicine surgery recovery birth death)
	      ;; ** 5.7 Mind, Perception & Cognition (32)
	      (SET
	       mind consciousness thought idea concept meaning reason logic
	       memory knowledge experience wisdom intelligence attention focus intuition
	       vision hearing touch perception illusion dream doubt belief
	       certainty curiosity surprise confusion clarity bias attention-focus intent)
	      ;; ** 5.8 Emotion, Attitude & Character (32)
	      (SET
	       emotion feeling mood joy sadness anger fear anxiety
	       trust disgust shame guilt pride envy hope despair
	       love hate empathy courage patience greed humility arrogance
	       calm stress pleasure comfort boredom excitement desire satisfaction)
	      ;; ** 5.9 Language, Signs & Communication (32)
	      (SET
	       language word sign symbol name label text message
	       speech voice question answer statement argument proof definition
	       story myth metaphor irony context tone noise signal
	       code syntax semantics grammar protocol translation medium channel)
	      ;; ** 5.10 Computation, Data & Systems Engineering (32)
	      (SET
	       data bit byte value variable constant type function
	       procedure method class instance interface module library algorithm
	       program compiler interpreter execution runtime thread process cache
	       storage database query index bug optimization architecture state-machine)
	      ;; ** 5.11 Actions: Existence, States & Modality (32)
	      (SET
	       exist become happen begin continue stop finish remain
	       appear disappear occur depend belong contain include consist
	       use need try fail succeed allow prevent force
	       cause enable require affect influence determine represent equal)
	      ;; ** 5.12 Actions: Creation, Transformation & Control (32)
	      (SET
	       create destroy delete erase break transform modify adapt
	       fix repair improve refine calibrate compute calculate analyze
	       measure compare sort filter search control manage regulate
	       guide block restrict release assemble divide combine replace)
	      ;; ** 5.13 Actions: Movement, Transfer & Manipulation (32)
	      (SET
	       move go come return pass send receive carry
	       push pull lift drop open close enter exit
	       join connect attach merge separate isolate hold store
	       keep lose find hide reveal protect reach follow)
	      ;; ** 5.14 Actions: Perception, Speech & Social (32)
	      (SET
	       see watch observe hear listen read write speak
	       tell ask explain argue agree refuse help serve
	       teach learn lead obey rebel give take buy
	       sell trade share steal punish reward permit forbid)
	      ;; ** 5.15 Society, Law, Politics & Economics (32)
	      (SET
	       person human individual group family community nation culture
	       society government law rule privilege duty crime justice
	       court police war peace weapon treaty border authority
	       economy market money price cost debt tax profit)
	      ;; ** 5.16 Artifacts, Logic & Qualities (32)
	      (SET
	       tool machine device vehicle building house room door
	       window book paper clock key lock box truth
	       falsehood fact hypothesis theorem equation number set relation
	       good bad valid invalid true false real virtual)))
