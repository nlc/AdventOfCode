t:{(x * x + 1)%2}
it:{(-1 + _sqrt[1 + 8 * x])%2} / also works with ?, pleasingly

s:"bvprqkfh"
sl:#s
pl:16
ps:1316
i:1; ns:!sl; do[_ceiling it ps + pl - sl; ns:{y,|y[(x-1)+!x]}[i;ns];i+:1]
`0: s@ns@(ps - 1) + ! pl

\\
