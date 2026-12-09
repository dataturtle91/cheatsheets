# Problem Solving w analizie danych i Business Intelligence

> Praktyczny przewodnik po 15 technikach diagnozowania błędów, wyjaśniania zmian biznesowych i kontroli jakości danych.

## A. Diagnostyka techniczna

### 1. Debugowanie metodą bisekcji (Binary Search Debugging)

**Istota:** zawężanie obszaru poszukiwania błędu poprzez dzielenie łańcucha przetwarzania danych na połowy.

**Procedura:**
1. Rozpisz pipeline na kolejne etapy i określ kryteria poprawności danych.
2. Sprawdź wynik po środkowym etapie.
3. Jeżeli wynik jest poprawny, badaj dalszą połowę; jeśli błędny — wcześniejszą.
4. Powtarzaj aż do wskazania pierwszej wadliwej transformacji.

**Przykład BI:** w ośmioetapowym procesie kalkulacji MRR wynik po etapie 4 jest poprawny, po 6 błędny, a po 5 również błędny. Podejrzaną operacją jest JOIN na etapie 5.

**Ograniczenie:** złożoność O(log n) testów dotyczy idealnego przypadku, w którym błąd utrzymuje się w dalszych etapach, a poprawność można jednoznacznie oceniać.

### 2. Minimalny przykład reprodukujący błąd (Minimal Reproducible Example, MRE)

**Istota:** odtworzenie problemu na najmniejszym możliwym fragmencie kodu i danych.

**Procedura:**
1. Wybierz rekordy, na których występuje problem.
2. Usuwaj zbędne kolumny, wiersze i transformacje, zachowując możliwość reprodukcji błędu.
3. Zapisz oczekiwany oraz rzeczywisty wynik.
4. Sprawdź poprawkę na przykładzie minimalnym, a następnie na pełnych danych.

**Przykład BI:** zamiast analizować milion rekordów, tworzysz dwie tabele testowe, w których jeden klucz występuje dwukrotnie, aby odtworzyć powielanie przy JOIN.

**Ograniczenie:** redukcja danych może usunąć warunek wywołujący problem, np. zależność czasową lub specyficzną kombinację kluczy.

### 3. Diagnostyka porównawcza (Differential Debugging)

**Istota:** wykrywanie różnic między wynikami dwóch implementacji, wersji kodu lub konfiguracji.

**Procedura:**
1. Ujednolić zakres czasowy, dane wejściowe, definicje miar i poziom szczegółowości.
2. Porównać wyniki na wspólnym kluczu.
3. Wyodrębnić rozbieżności i zbadać odpowiadające im transformacje.

**Przykład BI:** porównujesz MRR liczony w Qlik Sense z niezależnym zapytaniem SQL, używając klucza `subscription_id + month_end`.

**Ograniczenie:** zgodność wyników nie dowodzi poprawności — obie implementacje mogą zawierać ten sam błąd.

### 4. Śledzenie danych do źródła (Backtracking / Data Lineage)

**Istota:** przechodzenie od błędnego wyniku do rekordów źródłowych i transformacji, które go utworzyły.

**Procedura:**
1. Wybierz niepoprawny wynik lub rekord raportu.
2. Ustal jego identyfikatory oraz zależności między tabelami i miarami.
3. Cofaj się przez kolejne transformacje aż do danych źródłowych.
4. Udokumentuj pierwszy punkt rozbieżności.

**Przykład BI:** nieoczekiwany przychód klienta w raporcie śledzisz przez agregat miesięczny, pozycje faktur i dane transakcyjne.

**Ograniczenie:** agregacja może zacierać identyfikatory źródłowe. Warto projektować pipeline z zachowaniem identyfikowalności danych.

## B. Identyfikowanie przyczyn i wyjaśnianie zjawisk

### 5. Analiza przyczyn źródłowych (Root Cause Analysis, RCA)

**Istota:** odróżnianie symptomów, przyczyn bezpośrednich i głębszych mechanizmów prowadzących do problemu. RCA jest szerszą metodyką, która może wykorzystywać m.in. 5 Whys i diagram Ishikawy.

**Procedura:**
1. Zdefiniuj problem, jego zakres i skutki.
2. Zbierz dowody i odtwórz mechanizm powstania nieprawidłowości.
3. Zweryfikuj potencjalne przyczyny.
4. Usuń przyczynę i zaprojektuj kontrolę zapobiegającą nawrotom.

**Przykład BI:** zawyżone MRR jest symptomem, powielony JOIN — mechanizmem, a brak wersji abonamentu w kluczu oraz brak testu unikalności — przyczynami wymagającymi usunięcia.

**Ograniczenie:** problem może mieć wiele współdziałających przyczyn; nie należy na siłę wskazywać jednej.

### 6. Metoda pięciu dlaczego (5 Whys)

**Istota:** powtarzanie pytania o przyczynę kolejnych stwierdzonych faktów.

**Procedura:** zacznij od konkretnego symptomu, zapytaj dlaczego powstał, zweryfikuj odpowiedź i powtarzaj aż do uzyskania przyczyny, na którą można skutecznie oddziaływać.

**Przykład BI:** raport jest nieaktualny → odświeżanie nie zakończyło się → import nie przeszedł walidacji → zmienił się schemat źródła → zmiana schematu nie była objęta procesem powiadamiania.

**Ograniczenie:** pięć pytań to wskazówka, nie obowiązkowa liczba. Każde ogniwo wymaga dowodów, a rozgałęzienia przyczyn należy badać oddzielnie.

### 7. Diagram Ishikawy (Fishbone Diagram)

**Istota:** uporządkowanie potencjalnych przyczyn problemu według kategorii.

**Procedura:**
1. Zapisz precyzyjnie zdefiniowany problem.
2. Wyodrębnij kategorie przyczyn, np. źródła, transformacje, model danych, definicje biznesowe, infrastruktura.
3. Przypisz do kategorii hipotezy i określ sposób ich weryfikacji.
4. Zbadaj najbardziej prawdopodobne lub istotne przyczyny.

**Przykład BI:** rozbieżności liczby aktywnych licencji mogą wynikać z opóźnionego importu, nieprawidłowego filtra daty, relacji wiele-do-wielu lub różnej definicji aktywności.

**Ograniczenie:** diagram generuje hipotezy, ale sam nie stanowi dowodu związku przyczynowego.

### 8. Dekompozycja problemu (Problem Decomposition / Issue Trees)

**Istota:** rozbicie złożonego zagadnienia na mniejsze elementy, które można analizować niezależnie.

**Procedura:**
1. Zdefiniuj problem nadrzędny.
2. Rozłóż go na składowe logiczne lub matematyczne.
3. Ustal wkład poszczególnych składowych i priorytety dalszej analizy.

**Przykład BI:** zmianę MRR rozbijasz na New MRR, Expansion MRR, Contraction MRR, Churn MRR i ewentualne reaktywacje lub korekty zgodnie z przyjętą definicją. Alternatywnie badaj relację MRR = liczba klientów × ARPA.

**Ograniczenie:** kategorie powinny być możliwie rozłączne i wyczerpujące (MECE). Przy dekompozycji zmian iloczynu trzeba uwzględnić interakcję czynników.

### 9. Analiza oparta na hipotezach (Hypothesis-driven Analysis)

**Istota:** formułowanie konkurencyjnych wyjaśnień i sprawdzanie ich przewidywań na podstawie danych.

**Procedura:**
1. Opisz obserwację i sformułuj kilka hipotez.
2. Dla każdej określ przewidywania i wyniki, które mogłyby jej przeczyć.
3. Zaplanuj testy, uwzględniając alternatywne wyjaśnienia.
4. Zaktualizuj wnioski zgodnie z wynikami i niepewnością.

**Przykład BI:** po wzroście churnu sprawdzasz hipotezy dotyczące podwyżki cen, sezonowości, zmiany struktury klientów oraz błędu raportowania.

**Ograniczenie:** zgodność danych z hipotezą nie dowodzi jej prawdziwości. Wnioskowanie przyczynowe wymaga dodatkowych założeń lub odpowiedniego projektu badania.

### 10. Stratyfikacja i segmentacja (Stratification)

**Istota:** analizowanie zjawiska oddzielnie w grupach, aby wykryć różnice ukryte w agregatach.

**Procedura:**
1. Wybierz uzasadnione biznesowo wymiary podziału.
2. Oblicz miarę, liczebność i odpowiedni mianownik w każdej grupie.
3. Porównaj segmenty oraz ich zmiany w czasie.
4. Sprawdź, czy wynik globalny nie jest skutkiem zmiany struktury populacji.

**Przykład BI:** analizujesz churn według produktu, kohorty pozyskania i planu taryfowego, zamiast badać wyłącznie wskaźnik całej firmy.

**Ograniczenie:** małe grupy dają niestabilne oszacowania. Uważaj na paradoks Simpsona i przypadkowe zależności przy licznych porównaniach.

### 11. Analiza Pareto (Pareto Analysis)

**Istota:** priorytetyzacja kategorii problemów według ich udziału w łącznym skutku.

**Procedura:** zdefiniuj miarę wpływu, zagreguj ją według kategorii, posortuj malejąco i oblicz skumulowany udział. Skoncentruj dalsze działania na kategoriach o największym znaczeniu.

**Przykład BI:** klasyfikujesz 1000 błędnych rekordów: 580 związanych z JOIN, 240 z NULL, 90 z formatem, 60 z filtrami i 30 z pozostałymi przyczynami. Dwie pierwsze kategorie odpowiadają za 82% przypadków.

**Ograniczenie:** proporcja 80/20 nie jest prawem. Rzadki błąd może mieć większy wpływ finansowy niż wiele drobnych błędów — dobierz właściwą miarę.

## C. Weryfikacja jakości i zapobieganie błędom

### 12. Sprawdzanie niezmienników (Invariant Checking)

**Istota:** testowanie warunków, które muszą być spełnione przy określonych założeniach biznesowych lub technicznych.

**Procedura:**
1. Zdefiniuj warunek i jego zakres obowiązywania.
2. Zaimplementuj test zwracający naruszenia.
3. Uruchamiaj test po istotnych transformacjach i odświeżeniach danych.

**Przykład BI:** LEFT JOIN z najwyżej jednym dopasowaniem po prawej stronie powinien zachować liczbę wierszy lewej tabeli. Test unikalności klucza w DuckDB:

```sql
SELECT subscription_id, month_end, COUNT(*) AS n
FROM subscriptions
GROUP BY subscription_id, month_end
HAVING COUNT(*) > 1;
```

Brak wierszy oznacza brak wykrytych duplikatów tego klucza; wartości NULL należy sprawdzać osobnym testem.

**Ograniczenie:** spełnienie niezmienników nie gwarantuje pełnej poprawności danych.

### 13. Uzgadnianie danych (Data Reconciliation)

**Istota:** weryfikowanie zgodności danych między źródłami, warstwami modelu lub systemami raportowymi.

**Procedura:**
1. Ustal wspólną definicję populacji, miary, klucza i momentu pomiaru.
2. Porównaj sumy kontrolne i liczebności.
3. Porównaj rekordy na właściwym poziomie szczegółowości.
4. Wyjaśnij różnice, uwzględniając akceptowalne tolerancje.

**Przykład BI:** uzgadniasz listy aktywnych licencji z dwóch plików Excel w DuckDB przy użyciu `FULL OUTER JOIN` na kluczu `month_end + license_id`, po uprzednim sprawdzeniu jego unikalności i braku NULL. Identyfikujesz licencje występujące tylko w jednym źródle.

**Ograniczenie:** zgodne agregaty mogą maskować wzajemnie znoszące się rozbieżności. Różnice wynikające z definicji lub opóźnień nie zawsze są błędami.

### 14. Analiza wartości granicznych (Boundary Value Analysis)

**Istota:** testowanie wartości na granicy przedziału oraz bezpośrednio przed nią i po niej.

**Procedura:** określ granice reguły, przygotuj wartości testowe po obu stronach oraz na samej granicy, zapisz oczekiwane wyniki i porównaj je z wynikami rzeczywistymi.

**Przykład BI:** dla reguły aktywności `start_date <= month_end AND (end_date IS NULL OR end_date > month_end)` sprawdź abonamenty kończące się dzień przed końcem miesiąca, dokładnie w tym dniu i dzień później. Przy tej definicji data końca jest wyłączna, więc tylko ostatni przypadek jest aktywny (zakładając wcześniejszy start).

**Ograniczenie:** granice zależą od definicji biznesowych, precyzji czasu i stref czasowych. Testy graniczne nie zastępują testów innych przypadków.

### 15. Testowanie regresji (Regression Testing)

**Istota:** sprawdzanie, czy zmiana kodu, modelu lub procesu nie naruszyła wcześniejszych prawidłowych zachowań.

**Procedura:**
1. Przygotuj zweryfikowany zestaw danych testowych i oczekiwane wyniki.
2. Uruchom testy po każdej istotnej zmianie.
3. Wyjaśnij odchylenia i aktualizuj oczekiwania tylko przy uzasadnionych zmianach biznesowych.
4. Dodawaj test odtwarzający każdy naprawiony istotny błąd.

**Przykład BI:** po zmianie sposobu rozliczania abonamentów sprawdzasz MRR dla standardowego abonamentu, zmiany planu, anulowania, reaktywacji oraz końca miesiąca.

**Ograniczenie:** historyczny wynik nie jest automatycznie prawidłowy. Zestaw testowy wymaga niezależnej walidacji i utrzymania.

## Jak wybrać technikę?

| Sytuacja | Technika pierwszego wyboru |
|---|---|
| Nie wiadomo, gdzie pipeline zaczyna generować błędy | Bisekcja |
| Błąd trudno odtworzyć | MRE |
| Dwie implementacje dają różne wyniki | Differential Debugging |
| Konkretny rekord raportu jest błędny | Backtracking |
| Problem powraca | RCA, 5 Whys |
| Istnieje wiele możliwych przyczyn | Ishikawa, analiza hipotez |
| KPI zmienił się bez oczywistego wyjaśnienia | Dekompozycja, stratyfikacja |
| Trzeba ustalić priorytet napraw | Pareto |
| Reguły biznesowe są naruszane | Invariant Checking |
| Raporty lub źródła są niespójne | Data Reconciliation |
| Błędy dotyczą dat, progów lub zakresów | Boundary Value Analysis |
| Zmieniono kod lub model danych | Regression Testing |

## Uniwersalna procedura rozwiązywania problemów

- [ ] Zdefiniuj symptom, oczekiwany wynik i zakres problemu.
- [ ] Ustal wpływ biznesowy oraz priorytet.
- [ ] Zabezpiecz przykład błędu i zidentyfikuj dane wejściowe.
- [ ] Zlokalizuj problem i sformułuj konkurencyjne hipotezy.
- [ ] Zweryfikuj hipotezy, zmieniając możliwie jeden czynnik naraz.
- [ ] Napraw przyczynę i potwierdź poprawność wyniku.
- [ ] Dodaj test regresji lub kontrolę jakości oraz udokumentuj rozwiązanie.

## Literatura i materiały uzupełniające

- David J. Agans, *Debugging: The 9 Indispensable Rules for Finding Even the Most Elusive Software and Hardware Problems* (2002) — diagnostyka techniczna i dzielenie problemu.
- [Google SRE — Effective Troubleshooting](https://sre.google/sre-book/effective-troubleshooting/) — systematyczna diagnostyka i testowanie hipotez.
- [ASQ — Quality Tools](https://asq.org/quality-resources/quality-tools) oraz [Root Cause Analysis](https://asq.org/quality-resources/root-cause-analysis) — analiza przyczyn, Ishikawa, 5 Whys, Pareto.
- [IIBA — BABOK Guide](https://www.iiba.org/career-resources/a-business-analysis-professionals-foundation-for-success/babok/) — warsztat analizy biznesowej.
- Charles Conn, Robert McLean, *Bulletproof Problem Solving* (2019) — dekompozycja i planowanie analiz.
- Barr Moses, Lior Gavish, Molly Vorwerck, *Data Quality Fundamentals* (2022) — jakość i niezawodność danych.

---

**Uwaga metodyczna:** wybór 15 technik jest praktyczną syntezą na potrzeby BI, nie formalnym rankingiem ani jednolitym standardem. Niektóre metody są elementami szerszych podejść (np. 5 Whys w RCA). Przykłady są hipotetyczne, a nazwy angielskie ułatwiają dalsze samodzielne poszukiwania. Kod SQL ma charakter ilustracyjny i nie był uruchamiany na rzeczywistych danych.
