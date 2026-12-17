;; CZYSZCZENIE ODPOWIEDZIANEGO PYTANIA
;; czyszcenie odpowiedzianego pytania

(defrule clear-answered-question
  ?q <- (question-prompt (id ?attr))
  (trait (name ?attr))
  =>
  (retract ?q)
)

;; reguly zadawania pytan 

(defrule ask-need-money
  (not (trait (name need-money)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id need-money) (selection-mode single) (options yes no)))
)

;; need-money = no 

(defrule ask-have-money-to-spend
  (trait (name need-money) (value no))
  (not (trait (name have-money-to-spend)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id have-money-to-spend) (selection-mode single) (options yes no)))
)

(defrule ask-stay-in-hamilton
  (trait (name need-money) (value no))
  (trait (name have-money-to-spend) (value yes))
  (not (trait (name stay-in-hamilton)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id stay-in-hamilton) (selection-mode single) (options yes no)))
)

(defrule ask-use-brain-hamilton
  (trait (name need-money) (value no))
  (trait (name have-money-to-spend) (value yes))
  (trait (name stay-in-hamilton) (value yes))
  (not (trait (name use-brain)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id use-brain) (selection-mode single) (options yes no)))
)

(defrule ask-artistic-talent
  (trait (name need-money) (value no))
  (trait (name have-money-to-spend) (value no))
  (not (trait (name artistic-talent)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id artistic-talent) (selection-mode single) (options yes no)))
)

;; need-money = yes

(defrule ask-use-brain-work
  (trait (name need-money) (value yes))
  (not (trait (name use-brain)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id use-brain) (selection-mode single) (options yes no)))
)

;; need-money = yes, use-brain = yes

(defrule ask-work-in-office-lab
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (not (trait (name work-in-office-lab)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id work-in-office-lab) (selection-mode single) (options yes no)))
)

(defrule ask-work-at-mcmaster
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value yes))
  (not (trait (name work-at-mcmaster)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id work-at-mcmaster) (selection-mode single) (options yes no)))
)

(defrule ask-good-at-science
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value yes))
  (trait (name work-at-mcmaster) (value yes))
  (not (trait (name good-at-science)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id good-at-science) (selection-mode single) (options yes no)))
)

(defrule ask-decent-with-computers
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value yes))
  (trait (name work-at-mcmaster) (value no))
  (not (trait (name decent-with-computers)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id decent-with-computers) (selection-mode single) (options yes no)))
)

(defrule ask-good-at-coding
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value yes))
  (trait (name work-at-mcmaster) (value no))
  (trait (name decent-with-computers) (value yes))
  (not (trait (name good-at-coding)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id good-at-coding) (selection-mode single) (options yes no)))
)

(defrule ask-be-own-boss
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (not (trait (name be-own-boss)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id be-own-boss) (selection-mode single) (options yes no)))
)

(defrule ask-good-at-academics
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (trait (name be-own-boss) (value yes))
  (not (trait (name good-at-academics)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id good-at-academics) (selection-mode single) (options yes no)))
)

(defrule ask-good-at-teaching
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (trait (name be-own-boss) (value yes))
  (trait (name good-at-academics) (value yes))
  (not (trait (name good-at-teaching)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id good-at-teaching) (selection-mode single) (options yes no)))
)

(defrule ask-artistic
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (trait (name be-own-boss) (value yes))
  (trait (name good-at-academics) (value no))
  (not (trait (name artistic)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id artistic) (selection-mode single) (options yes no)))
)

(defrule ask-work-outside-brain
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (trait (name be-own-boss) (value no))
  (not (trait (name work-outside)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id work-outside) (selection-mode single) (options yes no)))
)

;; need-money = yes, use-brain = no 

(defrule ask-work-outside-no-brain
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (not (trait (name work-outside)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id work-outside) (selection-mode single) (options yes no)))
)

(defrule ask-hard-physical-labour
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value yes))
  (not (trait (name hard-physical-labour)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id hard-physical-labour) (selection-mode single) (options yes no)))
)

(defrule ask-like-camping
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value yes))
  (trait (name hard-physical-labour) (value no))
  (not (trait (name like-camping)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id like-camping) (selection-mode single) (options yes no)))
)

(defrule ask-showering-infrequently
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value yes))
  (trait (name hard-physical-labour) (value yes))
  (not (trait (name showering-infrequently)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id showering-infrequently) (selection-mode single) (options yes no)))
)

(defrule ask-like-animals
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value yes))
  (trait (name hard-physical-labour) (value yes))
  (trait (name showering-infrequently) (value no))
  (not (trait (name like-animals)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id like-animals) (selection-mode single) (options yes no)))
)

(defrule ask-work-with-food-drink
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (not (trait (name work-with-food-drink)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id work-with-food-drink) (selection-mode single) (options yes no)))
)

(defrule ask-good-people-skills
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value yes))
  (not (trait (name good-people-skills)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id good-people-skills) (selection-mode single) (options yes no)))
)

(defrule ask-know-cocktails
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value yes))
  (trait (name good-people-skills) (value yes))
  (not (trait (name know-cocktails)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id know-cocktails) (selection-mode single) (options yes no)))
)

(defrule ask-mind-getting-greasy
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value yes))
  (trait (name good-people-skills) (value no))
  (not (trait (name mind-getting-greasy)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id mind-getting-greasy) (selection-mode single) (options yes no)))
)

(defrule ask-like-burgers
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value yes))
  (trait (name good-people-skills) (value no))
  (trait (name mind-getting-greasy) (value no))
  (not (trait (name like-burgers)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id like-burgers) (selection-mode single) (options yes no)))
)

(defrule ask-good-at-telling-people
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (not (trait (name good-at-telling-people)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id good-at-telling-people) (selection-mode single) (options yes no)))
)

(defrule ask-bulky
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (trait (name good-at-telling-people) (value yes))
  (not (trait (name bulky)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id bulky) (selection-mode single) (options yes no)))
)

(defrule ask-good-swimmer
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (trait (name good-at-telling-people) (value yes))
  (trait (name bulky) (value no))
  (not (trait (name good-swimmer)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id good-swimmer) (selection-mode single) (options yes no)))
)

(defrule ask-fine-with-travelling
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (trait (name good-at-telling-people) (value no))
  (not (trait (name fine-with-travelling)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id fine-with-travelling) (selection-mode single) (options yes no)))
)

(defrule ask-afraid-of-needles
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (trait (name good-at-telling-people) (value no))
  (trait (name fine-with-travelling) (value no))
  (not (trait (name afraid-of-needles)))
  (not (question-prompt))
  (not (recommendation))
  =>
  (assert (question-prompt (id afraid-of-needles) (selection-mode single) (options yes no)))
)

;; reguly konkluzji koncowych

(defrule conclude-summer-student
  (trait (name need-money) (value no))
  (trait (name have-money-to-spend) (value yes))
  (trait (name stay-in-hamilton) (value yes))
  (trait (name use-brain) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job summer-student)))
)

(defrule conclude-couch-potato
  (trait (name need-money) (value no))
  (trait (name have-money-to-spend) (value yes))
  (trait (name stay-in-hamilton) (value yes))
  (trait (name use-brain) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job couch-potato)))
)

(defrule conclude-world-traveller
  (trait (name need-money) (value no))
  (trait (name have-money-to-spend) (value yes))
  (trait (name stay-in-hamilton) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job world-traveller)))
)

(defrule conclude-performer-musician
  (trait (name need-money) (value no))
  (trait (name have-money-to-spend) (value no))
  (trait (name artistic-talent) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job performer-musician)))
)

(defrule conclude-intern-apprentice
  (trait (name need-money) (value no))
  (trait (name have-money-to-spend) (value no))
  (trait (name artistic-talent) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job intern-apprentice)))
)

(defrule conclude-research-assistant
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value yes))
  (trait (name work-at-mcmaster) (value yes))
  (trait (name good-at-science) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job research-assistant)))
)

(defrule conclude-mcmaster-office-assistant
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value yes))
  (trait (name work-at-mcmaster) (value yes))
  (trait (name good-at-science) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job mcmaster-office-assistant)))
)

(defrule conclude-software-developer
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value yes))
  (trait (name work-at-mcmaster) (value no))
  (trait (name decent-with-computers) (value yes))
  (trait (name good-at-coding) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job software-developer)))
)

(defrule conclude-admin-assistant-secretary
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value yes))
  (trait (name work-at-mcmaster) (value no))
  (trait (name decent-with-computers) (value yes))
  (trait (name good-at-coding) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job admin-assistant-secretary)))
)

(defrule conclude-civil-servant
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value yes))
  (trait (name work-at-mcmaster) (value no))
  (trait (name decent-with-computers) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job civil-servant)))
)

(defrule conclude-tutor
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (trait (name be-own-boss) (value yes))
  (trait (name good-at-academics) (value yes))
  (trait (name good-at-teaching) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job tutor)))
)

(defrule conclude-usra-recipient
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (trait (name be-own-boss) (value yes))
  (trait (name good-at-academics) (value yes))
  (trait (name good-at-teaching) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job usra-recipient)))
)

(defrule conclude-performer-busker
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (trait (name be-own-boss) (value yes))
  (trait (name good-at-academics) (value no))
  (trait (name artistic) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job performer-busker)))
)

(defrule conclude-small-business-owner
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (trait (name be-own-boss) (value yes))
  (trait (name good-at-academics) (value no))
  (trait (name artistic) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job small-business-owner)))
)

(defrule conclude-summer-camp-leader
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (trait (name be-own-boss) (value no))
  (trait (name work-outside) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job summer-camp-leader)))
)

(defrule conclude-museum-interpreter
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value yes))
  (trait (name work-in-office-lab) (value no))
  (trait (name be-own-boss) (value no))
  (trait (name work-outside) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job museum-interpreter)))
)

(defrule conclude-provincial-park-employee
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value yes))
  (trait (name hard-physical-labour) (value no))
  (trait (name like-camping) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job provincial-park-employee)))
)

(defrule conclude-fruit-picker
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value yes))
  (trait (name hard-physical-labour) (value no))
  (trait (name like-camping) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job fruit-picker)))
)

(defrule conclude-tree-planter
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value yes))
  (trait (name hard-physical-labour) (value yes))
  (trait (name showering-infrequently) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job tree-planter)))
)

(defrule conclude-farm-labourer
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value yes))
  (trait (name hard-physical-labour) (value yes))
  (trait (name showering-infrequently) (value no))
  (trait (name like-animals) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job farm-labourer)))
)

(defrule conclude-landscaper
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value yes))
  (trait (name hard-physical-labour) (value yes))
  (trait (name showering-infrequently) (value no))
  (trait (name like-animals) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job landscaper)))
)

(defrule conclude-bartender
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value yes))
  (trait (name good-people-skills) (value yes))
  (trait (name know-cocktails) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job bartender)))
)

(defrule conclude-barrista
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value yes))
  (trait (name good-people-skills) (value yes))
  (trait (name know-cocktails) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job barrista)))
)

(defrule conclude-grocery-store-employee
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value yes))
  (trait (name good-people-skills) (value no))
  (trait (name mind-getting-greasy) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job grocery-store-employee)))
)

(defrule conclude-fast-food-employee
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value yes))
  (trait (name good-people-skills) (value no))
  (trait (name mind-getting-greasy) (value no))
  (trait (name like-burgers) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job fast-food-employee)))
)

(defrule conclude-prep-cook-dishwasher
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value yes))
  (trait (name good-people-skills) (value no))
  (trait (name mind-getting-greasy) (value no))
  (trait (name like-burgers) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job prep-cook-dishwasher)))
)

(defrule conclude-security-guard-bouncer
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (trait (name good-at-telling-people) (value yes))
  (trait (name bulky) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job security-guard-bouncer)))
)

(defrule conclude-lifeguard
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (trait (name good-at-telling-people) (value yes))
  (trait (name bulky) (value no))
  (trait (name good-swimmer) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job lifeguard)))
)

(defrule conclude-sport-referee
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (trait (name good-at-telling-people) (value yes))
  (trait (name bulky) (value no))
  (trait (name good-swimmer) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job sport-referee)))
)

(defrule conclude-brand-promoter
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (trait (name good-at-telling-people) (value no))
  (trait (name fine-with-travelling) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job brand-promoter)))
)

(defrule conclude-sales-clerk
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (trait (name good-at-telling-people) (value no))
  (trait (name fine-with-travelling) (value no))
  (trait (name afraid-of-needles) (value yes))
  (not (recommendation))
  =>
  (assert (recommendation (job sales-clerk)))
)

(defrule conclude-medical-test-subject
  (trait (name need-money) (value yes))
  (trait (name use-brain) (value no))
  (trait (name work-outside) (value no))
  (trait (name work-with-food-drink) (value no))
  (trait (name good-at-telling-people) (value no))
  (trait (name fine-with-travelling) (value no))
  (trait (name afraid-of-needles) (value no))
  (not (recommendation))
  =>
  (assert (recommendation (job medical-test-subject)))
)