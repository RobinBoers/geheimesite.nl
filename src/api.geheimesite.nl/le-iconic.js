function wrapCharacter(char, className) {
  const walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT, null, false);

  const nodes = [];
  while (walker.nextNode()) {
    nodes.push(walker.currentNode);
  }

  for(const node of nodes) {
    if (node.nodeValue.includes(char)) {
      const frag = document.createDocumentFragment();
      for (const ch of node.nodeValue) {
        if (ch === char) {
          const span = document.createElement("span");
          span.className = className;
          span.textContent = ch;
          frag.appendChild(span);
        } else {
          frag.appendChild(document.createTextNode(ch));
        }
      }
      node.parentNode.replaceChild(frag, node);
    }
  }
}

function replaceCharacter(searchChar, replacement) {
  const walker = document.createTreeWalker(
    document.body,
    NodeFilter.SHOW_TEXT,
    null,
    false
  );

  const nodes = [];
  while (walker.nextNode()) {
    nodes.push(walker.currentNode);
  }

  for (const node of nodes) {
    if (node.nodeValue.includes(searchChar)) {
      node.nodeValue = node.nodeValue.split(searchChar).join(replacement);
    }
  }
}

wrapCharacter("Σ", "sigma");
wrapCharacter("θ", "theta");
replaceCharacter("ţ", "x");
