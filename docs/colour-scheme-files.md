# Colour scheme files

*Export* and *Import* in Settings › Colours use plain JSON. One scheme:

```json
{
  "name": "Sea",
  "colors": ["00CABF", "0EB6D6", "1894E9",
             "49F2C7", "AAE6DA", "8F88F1",
             "A1FCFE", "BBA0FB", "BD5EFA"]
}
```

or a list of them, as written by *Export All*. The nine colours are a 3 × 3 grid read row by row from the top left: the top row is the top edge of the screen, the middle colour sits behind the logo. Each colour is six hex digits (`00CABF`, upper or lower case) with an optional leading `#`; spaces are not trimmed. A scheme needs exactly nine colours. Anything else is skipped, not padded or corrected, and one message afterwards names each skipped file or scheme and why. Imported schemes are always added as new ones and never overwrite yours.

## Share a scheme

Made a scheme you like? Export it in Settings › Colours and [send it in](https://github.com/CoachSteff/feedback/issues/new?template=scheme-dayshade.yml). Schemes Steff picks are listed with your GitHub handle.
