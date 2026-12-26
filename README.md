# Can repeated addition of the next integer with the same number of distinct prime factors avoid every prime power?

## Original statement

Is there a composite integer $n>1$ such that, for every integer $i\ge 0$,
$$\omega(T^i(n))\ge 2\,?$$

## Source or original work

Living Hell posed this question on MathOverflow on May 3, 2017. Wojowu clarified the equal count requirement. Dugongue later recorded the iteration in Open Math Agents.

## Definitions and assumptions

For any integer $n>1$, let $\omega(n)$ count its distinct prime divisors. Start at an integer greater than one. Stop on reaching a prime power, including a prime. Otherwise add the least larger integer with the same count. In symbols, put
$$b(n)=\min\{m\in\mathbb N:m>n,\ \omega(m)=\omega(n)\},\qquad T(n)=n+b(n).$$
At each step recompute the count from the current integer. Write $T^0(n)=n$ and $T^{i+1}(n)=T(T^i(n))$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Is there a composite number for which this game with composite numbers never ends?

https://api.stackexchange.com/2.3/revisions/74FD879E-85FA-4505-AD3C-A11952668047?site=mathoverflow&filter=%21X%2Ae7ZtwXGmYxmriqOsSXO

Paper 6b3012c1923615ffa3d9d0c1 / 3 / root

SHA-256: 1743c90a2b8a10726dd3546cc5a060f51a587e4d099c1707771572bb5eae0467

Living Hell, MathOverflow 268929, second revision, paragraphs 2 to 5, from the prime power stopping rule through the indented existence question.

Choose some natural number $>1$. If the chosen natural number is of the form $p^n$, where $p \in \mathbb P$ and $n \in \mathbb N$ then the game is over.
But if the chosen number has $k \geq2$ different prime factors (abbreviated as dpf in the rest of the text) then we add to that number the next number which also has $k$ dpf. If after adding we arrive at the number of the form $p^n$ then the game is over. But if after adding we arrive at a number that has $l \geq 2$ dpf then we add to it the next number which has $l$ dpf. We continue in this way until we arrive at the number of the form $p^n$ and then the game is over.
To clarify if something is not clear, let us take as an example the number $12$. It has two dpf and the next number that has two dpf is $14$ so we arrive at $12+14=26$ which has two dpf, the next number that has two dpf is $28$ so we arrive at $26+28=54$ which has two dpf and the next one with two dpf is $55$ so we arrive at $54+55=109$ which is prime and the game is over.
Does there exist at least one composite number for which this game is never over?
