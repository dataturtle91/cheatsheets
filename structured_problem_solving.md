# Strukturyzowanie i rozwiązywanie złożonych problemów w BI

*Structured Problem Solving in Business Intelligence*

## 1. Założenia

Rozwiązywanie złożonych problemów analitycznych i implementacyjnych wymaga systematycznego podejścia, pozwalającego ograniczyć złożoność zadania, zredukować niepewność oraz opracować plan działania. Zamiast bezpośrednio przystępować do implementacji, należy najpierw zrozumieć problem, odpowiednio go reprezentować, a następnie podzielić na elementy możliwe do samodzielnego rozwiązania.

## 2. Definiowanie i strukturyzowanie problemu

### 2.1. Problem Framing – ramowanie problemu

Precyzyjne określenie problemu, jego kontekstu, zakresu oraz oczekiwanego rezultatu.

**Procedura:**
- Określ cel zadania.
- Zdefiniuj oczekiwany rezultat.
- Zidentyfikuj ograniczenia i wymagania.
- Ustal kryteria poprawności rozwiązania.

**Przykład BI:** ustalenie definicji aktywnej licencji przed rozpoczęciem implementacji raportu dotyczącego liczby abonamentów.

### 2.2. Problem Decomposition – dekompozycja problemu

Podział złożonego problemu na mniejsze podproblemy. Dekompozycję należy kontynuować do momentu, w którym poszczególne elementy stają się możliwe do rozwiązania.

**Przykład BI:** podział kalkulacji MRR na identyfikację aktywnych abonamentów, normalizację okresów rozliczeniowych, przypisanie przychodów i agregację miesięczną.

### 2.3. MECE – rozłączność i kompletność

Zasada dekompozycji, zgodnie z którą wyróżnione kategorie powinny być wzajemnie rozłączne i łącznie wyczerpywać analizowany zakres.

**Przykład BI:** klasyfikacja klientów według jednoznacznie zdefiniowanych statusów, tak aby każdy klient należał do dokładnie jednej kategorii.

### 2.4. Backward Planning – planowanie wsteczne

Rozpoczęcie planowania od oczekiwanego rezultatu i stopniowe cofanie się do warunków niezbędnych do jego uzyskania.

**Przykład BI:**

```text
Raport końcowy
    ↓
Definicje wskaźników
    ↓
Wymagany model danych
    ↓
Transformacje danych
    ↓
Dane źródłowe
```

Kierunek planowania jest przeciwny do kierunku późniejszego przetwarzania danych.

### 2.5. Issue Tree – drzewo problemów

Hierarchiczna reprezentacja problemu, jego składowych lub potencjalnych wyjaśnień.

**Przykład BI:**

```text
Spadek MRR
├── Spadek liczby klientów
│   ├── Wzrost churnu
│   └── Spadek akwizycji
└── Spadek ARPA
    ├── Zmiany cen
    ├── Rabaty
    └── Zmiana struktury usług
```

Technika pozwala uporządkować kierunki analizy oraz ograniczyć ryzyko pominięcia istotnych czynników.

### 2.6. Problem Reformulation – przeformułowanie problemu

Przedstawienie problemu w inny sposób, który może ułatwić znalezienie rozwiązania.

**Przykład BI:** zamiast obliczać liczbę aktywnych licencji od podstaw dla każdego miesiąca, rozważyć obliczanie jej na podstawie stanu początkowego oraz miesięcznych przyrostów i ubytków.

### 2.7. Dependency Mapping – mapowanie zależności

Identyfikowanie zależności pomiędzy poszczególnymi elementami zadania oraz ustalanie kolejności ich realizacji.

**Przykład BI:** rozrysowanie zależności pomiędzy tabelami źródłowymi, transformacjami SQL, modelem danych Qlik Sense i wskaźnikami biznesowymi.

## 3. Redukowanie niepewności

### 3.1. Knowns & Unknowns – identyfikowanie niewiadomych

Rozdzielenie posiadanej wiedzy na potwierdzone fakty, założenia wymagające weryfikacji oraz niewiadome.

**Przykład BI:** przed rozpoczęciem kalkulacji churnu ustalenie, czy dostępne dane pozwalają odróżnić rezygnację klienta od czasowego zawieszenia usługi.

### 3.2. Problem Simplification – upraszczanie problemu

Rozwiązanie uproszczonej wersji problemu, a następnie stopniowe uwzględnianie dodatkowych wymagań i komplikacji.

**Przykład BI:** opracowanie kalkulacji MRR najpierw dla abonamentów miesięcznych, następnie rocznych, a później uwzględnienie rabatów i zmian cen.

### 3.3. Worked Example – ręczne rozwiązanie przykładu

Ręczne rozwiązanie reprezentatywnego przypadku przed opracowaniem rozwiązania ogólnego.

**Przykład BI:** obliczenie w Excelu oczekiwanego MRR dla kilku abonamentów przed implementacją odpowiedniego zapytania SQL.

Uzyskane wyniki mogą następnie pełnić funkcję danych testowych.

### 3.4. Technical Spike – eksperyment techniczny

Krótka, ograniczona czasowo eksploracja problemu, której celem jest zdobycie wiedzy niezbędnej do zaprojektowania rozwiązania.

**Przykład BI:** sprawdzenie na niewielkim zbiorze danych, czy funkcje `range()` i `generate_series()` w DuckDB pozwalają wygenerować miesięczne okresy aktywności abonamentów.

### 3.5. Analogical Reasoning – rozumowanie przez analogię

Poszukiwanie podobnego, wcześniej rozwiązanego problemu oraz adaptowanie zastosowanej w nim metody.

**Przykład BI:** wykorzystanie logiki obliczania miesięcznej liczby aktywnych abonamentów do analizy aktywności innych usług.

Analogia dostarcza hipotezy dotyczącej rozwiązania, ale nie gwarantuje jego poprawności.

### 3.6. Exploratory Data Analysis – eksploracyjna analiza danych

Wstępne badanie danych w celu poznania ich struktury, rozkładów, zależności oraz ograniczeń.

**Przykład BI:** przed zaprojektowaniem modelu danych sprawdzenie typów zmiennych, unikalności kluczy, duplikatów, braków danych oraz liczności relacji między tabelami.

### 3.7. Assumption Testing – weryfikowanie założeń

Jawne formułowanie założeń, na których opiera się planowane rozwiązanie, oraz sprawdzanie ich poprawności.

**Przykład BI:** zweryfikowanie założenia, że każdemu identyfikatorowi abonamentu odpowiada dokładnie jeden klient.

Technika ogranicza ryzyko budowania poprawnego technicznie rozwiązania na błędnych przesłankach.

### 3.8. Hypothesis-driven Analysis – analiza oparta na hipotezach

Formułowanie konkurencyjnych wyjaśnień problemu, wyprowadzanie z nich przewidywań oraz konfrontowanie ich z danymi.

**Przykład BI:** sprawdzenie, czy wzrost churnu wynika ze zmian cen, sezonowości, zmiany struktury klientów czy problemów technicznych.

Samo potwierdzenie przewidywania nie musi oznaczać potwierdzenia związku przyczynowego.

## 4. Projektowanie i implementacja rozwiązania

### 4.1. Pseudocode – pseudokod

Zapisanie logiki rozwiązania w języku naturalnym lub uproszczonej notacji, niezależnie od składni języka programowania.

**Przykład BI:**

```text
Dla każdego abonamentu:
    Ustal okres aktywności
    Wyznacz miesiące rozliczeniowe
    Przelicz przychód na wartość miesięczną
    Przypisz przychód do odpowiednich miesięcy

Zagreguj przychód według miesiąca i produktu
```

Technika pozwala oddzielić projektowanie algorytmu od jego implementacji.

### 4.2. Visual Problem Solving – wizualizacja problemu

Wykorzystanie diagramów, schematów przepływu danych, tabel i innych reprezentacji graficznych w celu zrozumienia problemu.

**Przykład BI:** rozrysowanie pipeline'u danych przed rozpoczęciem implementacji procesu ETL.

Wizualizacja odciąża pamięć roboczą i ułatwia dostrzeganie zależności.

### 4.3. Top-down Design – projektowanie od ogółu do szczegółu

Rozpoczęcie projektowania od ogólnej architektury rozwiązania, a następnie stopniowe uszczegóławianie jego elementów.

**Przykład BI:** zaprojektowanie struktury zapytania SQL w postaci kolejnych CTE przed napisaniem ich szczegółowej logiki.

### 4.4. Bottom-up Design – projektowanie od szczegółu do ogółu

Budowanie rozwiązania poprzez tworzenie i łączenie mniejszych, samodzielnie działających komponentów.

**Przykład BI:** opracowanie niezależnych transformacji czyszczących dane, normalizujących identyfikatory i obliczających przychody, a następnie połączenie ich w jeden pipeline.

### 4.5. Incremental Development – rozwój przyrostowy

Stopniowe rozbudowywanie rozwiązania przy jednoczesnym weryfikowaniu poprawności kolejnych przyrostów.

**Przykład BI:** dodawanie kolejnych CTE do zapytania SQL i kontrolowanie wyników po każdej transformacji.

### 4.6. Prototyping – prototypowanie

Stworzenie uproszczonej, roboczej wersji rozwiązania w celu zweryfikowania koncepcji, wymagań i wykonalności.

**Przykład BI:** przygotowanie prototypu dashboardu w Excelu przed jego implementacją w Qlik Sense.

Prototyp nie musi spełniać wszystkich wymagań dotyczących wydajności, automatyzacji i wyglądu.

### 4.7. Test-Driven Development (TDD) – rozwój sterowany testami

Podejście polegające na definiowaniu testów przed implementacją właściwego rozwiązania.

**Procedura:**
- Zdefiniuj oczekiwany wynik i przygotuj test.
- Uruchom test, potwierdzając, że niezaimplementowane rozwiązanie go nie spełnia.
- Zaimplementuj logikę pozwalającą przejść test.
- Uporządkuj kod bez zmiany jego działania.

**Przykład BI:** przygotowanie tabeli z przykładowymi abonamentami i oczekiwanymi wartościami MRR przed napisaniem zapytania SQL.

## 5. Priorytetyzacja i wybór rozwiązania

### 5.1. Risk-first Approach – podejście oparte na ryzyku

Rozpoczynanie pracy od elementów charakteryzujących się największą niepewnością lub ryzykiem niepowodzenia.

**Przykład BI:** sprawdzenie dostępności historycznych danych o abonamentach przed projektowaniem raportu dotyczącego historycznego MRR.

### 5.2. Impact–Effort Analysis – analiza wpływu i nakładu pracy

Priorytetyzowanie działań na podstawie ich potencjalnej wartości oraz kosztu realizacji.

**Przykład BI:** wybór pomiędzy automatyzacją często wykonywanej transformacji a optymalizacją rzadko uruchamianego raportu.

### 5.3. Decision Matrix – macierz decyzyjna

Porównywanie alternatywnych rozwiązań według wcześniej zdefiniowanych kryteriów.

**Przykład BI:** wybór technologii do realizacji transformacji danych.

| Kryterium | SQL | Power Query | R |
|---|---:|---:|---:|
| Wydajność | 5 | 3 | 4 |
| Czytelność | 4 | 4 | 4 |
| Integracja | 5 | 4 | 2 |
| Łatwość utrzymania | 5 | 4 | 3 |
| Suma | 19 | 15 | 13 |

Oceny są przykładowe i zależą od konkretnego środowiska technologicznego. Kryteriom można również przypisywać wagi.

### 5.4. Constraint Analysis – analiza ograniczeń

Identyfikowanie ograniczeń technicznych, biznesowych i organizacyjnych determinujących zbiór możliwych rozwiązań.

**Przykład BI:** uwzględnienie dostępności danych, uprawnień, pamięci operacyjnej, czasu odświeżania raportu oraz dopuszczalnych technologii.

### 5.5. Timeboxing – ograniczenie czasowe

Wyznaczenie określonego przedziału czasu na eksplorację problemu lub poszukiwanie rozwiązania.

**Przykład BI:** przeznaczenie 30 minut na sprawdzenie możliwości implementacji określonej transformacji w SQL, a następnie ponowna ocena obranej strategii.

## 6. Dobór techniki do rodzaju trudności

| Rodzaj trudności | Zalecana technika |
|---|---|
| Nie rozumiem celu zadania | Problem Framing |
| Problem jest zbyt złożony | Problem Decomposition |
| Nie wiem, jak uporządkować problem | Issue Tree, MECE |
| Znam cel, ale nie znam drogi | Backward Planning |
| Dotychczasowe podejście nie działa | Problem Reformulation |
| Nie znam zależności między elementami | Dependency Mapping |
| Brakuje mi wiedzy | Knowns & Unknowns |
| Nie rozumiem danych | Exploratory Data Analysis |
| Nie rozumiem logiki obliczeń | Worked Example |
| Nie potrafię rozwiązać pełnego problemu | Problem Simplification |
| Nie znam możliwości narzędzia | Technical Spike |
| Nie jestem pewien swoich założeń | Assumption Testing |
| Nie wiem, jak wyjaśnić zjawisko | Hypothesis-driven Analysis |
| Nie wiem, jak napisać kod | Pseudocode |
| Nie potrafię uporządkować architektury | Top-down Design |
| Nie wiem, od czego zacząć implementację | Bottom-up Design |
| Tracę kontrolę nad złożonością kodu | Incremental Development |
| Nie wiem, czy rozwiązanie jest wykonalne | Prototyping |
| Nie wiem, jak zapewnić poprawność kodu | Test-Driven Development |
| Mam kilka alternatywnych rozwiązań | Decision Matrix |
| Nie wiem, czym zająć się najpierw | Risk-first Approach |
| Zbyt długo szukam rozwiązania | Timeboxing |

## 7. Uniwersalna procedura rozwiązywania złożonych zadań

### Checklista Problem Solving

- [ ] Zdefiniuj problem i jego kontekst.
- [ ] Określ oczekiwany rezultat i kryteria poprawności.
- [ ] Zidentyfikuj ograniczenia, założenia i niewiadome.
- [ ] Rozrysuj problem oraz zależności między jego elementami.
- [ ] Podziel problem na mniejsze podproblemy.
- [ ] Przygotuj uproszczony, ręcznie rozwiązany przykład.
- [ ] Zweryfikuj najbardziej ryzykowne założenia.
- [ ] Zaprojektuj rozwiązanie i zapisz jego logikę.
- [ ] Przygotuj przypadki testowe.
- [ ] Zaimplementuj najmniejszy działający fragment.
- [ ] Stopniowo rozbudowuj i testuj rozwiązanie.
- [ ] Zweryfikuj rezultat względem wymagań biznesowych.

## 8. Literatura uzupełniająca

| Publikacja | Autor | Tematyka |
|---|---|---|
| *How to Solve It* | George Pólya | Heurystyki rozwiązywania problemów |
| *Bulletproof Problem Solving* | Charles Conn, Robert McLean | Strukturyzowanie problemów biznesowych |
| *Think Like a Programmer* | V. Anton Spraul | Rozwiązywanie problemów implementacyjnych |
| *The Pragmatic Programmer* | David Thomas, Andrew Hunt | Metodyka pracy technicznej |
| *Debugging: The 9 Indispensable Rules* | David J. Agans | Systematyczna diagnostyka |
| *Exploratory Data Analysis* | John W. Tukey | Eksploracja danych |
| *BABOK Guide* | IIBA | Metodyka analizy biznesowej |

## 9. Fundamentalne zasady Problem Solving

- Oddziel zrozumienie problemu od jego rozwiązania.
- Oddziel projektowanie rozwiązania od implementacji.
- Złożoność redukuj poprzez dekompozycję.
- Niepewność redukuj poprzez eksperymentowanie.
- Założenia traktuj jako twierdzenia wymagające weryfikacji.
- Rozpoczynaj od prostych przypadków.
- Buduj rozwiązania przyrostowo.
- Regularnie weryfikuj wyniki cząstkowe.
- Zmieniaj reprezentację problemu, gdy dotychczasowe podejście nie przynosi efektów.
- Wykorzystuj AI do eksploracji i projektowania rozwiązań, zachowując kontrolę nad ich logiką i poprawnością.

---

**Podsumowanie:** brak wiedzy o tym, jak rozwiązać problem, nie oznacza braku możliwości podjęcia działania. Pierwszym zadaniem może być zdobycie informacji, uproszczenie problemu lub zmiana sposobu jego reprezentacji.

Notatka obejmuje 27 technik. Ich dobór, klasyfikacja i procedura stanowią syntezę metod z zakresu analizy biznesowej, inżynierii oprogramowania, metodologii naukowej i zarządzania projektami, a nie jeden formalny standard.
