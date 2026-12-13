# Run Bun! manual header artwork

## Choose the scene

Read the current section before drawing. Use the existing Run Bun! art guides and character portraits. Match the smooth, detailed storybook finish, with natural clouds and no stippling. Keep lettering, frames and ornaments out of the illustration. Studio draws the title separately.

| Header | Scene |
| --- | --- |
| Intro (The War) | The rivalry between Buns and Dogs |
| Setup | Cards, dice and Coins laid out for play |
| The Day | A valley moving from daylight to dusk |
| The Turn | The frightened gray cover Bun fleeing a demon Dog, dropping Carrots. Use Manual/Images/Cover/Logo.png for her expression, goggles and clothing. Reserve Aisling for Hi Bun. |
| Hi Bun | Aisling with a Carrot |
| Hi Dog | Harrow following a scent. Match the portrait and both ivory sabers. |

## Compose for narrow and ultrawide windows

1. Keep the action at the far right. Check it in a narrow crop before extending the landscape. Leave the left side available for the title fade. A narrow window crops scenery from the left.
2. Measure the usable height of the H1 bar in CSS pixels. The minimum source width is the target bar width multiplied by the PNG height and divided by the usable bar height, rounded up. For 3,440 pixels at 70 pixels high with a 226-pixel source, allow at least 11,107 pixels. The Turn uses 11,160 by 226. At 80 pixels high it spans about 3,950 pixels. A bar below 70 pixels may need additional scenery.
3. Generate the hero scene as a thin panoramic strip. Crop off all matte and separator lines. Generate extra scenery separately, matching the light, horizon, road, wall and perspective. For multiple strips, plan a different connector for every join in the same panorama. For example, move from a stone arch to a cloud bank, then to a hedgerow and a stretch of open water. In a workshop, vary the joins between a brass upright, a shaft of light, a trailing vine and a book spine. Give neighboring strips matching edges for that join only. Never reuse, mirror or tile the same tree, object or landmark to hide multiple seams. Inspect the actual row boundaries before cutting.
4. For The Turn, three 2,730 by 226 scenery strips overlap each other and the approved 3,600 by 226 strip by 210 pixels at each join. Blend within the overlap. Restore scenery beneath any old left fade from the original source. Keep the approved characters and props at their original scale and position relative to the right edge. Copy the protected region directly and compare decoded RGBA bytes after saving. The Turn preserves the rightmost 2,150 pixels.
5. Inspect the full panorama and the joins at actual size. Check for repeated scenery, visible seams, distorted faces, clipped ears, stray lines and unexpected transparent gaps.

## Install and verify

- Before writing, coordinate a pause in manual saves. Back up the current PNG and Manual/Config/Appearance.lua in the game's Backups folder. Preserve unrelated work.
- Save the PNG here under the matching header name. In Appearance choose the section's Header variant, then Headings and sections, Level 1 heading background. Keep the whole section, page, other heading levels and Markdown unchanged.
- Under Artwork use right center, no repeat and a size of `auto 100%` in Exact values. This preserves proportions and fills the height. Contain can shrink the panorama into a shallow strip.
- Anchor the fade to the title bar so it survives cropping. The Turn uses a parchment background of `#f5dfb9` and this Shadow value retaining the original top highlight and outer shadow.

  `inset 0 1px #fff9, inset 19rem 0 6rem -6rem #f5dfb9, 0 3px 6px #58391422`

- Adjust the inset for the actual title length. Check contrast over bright and dark scenery. Verify the saved variant, image path and generated H1 selector. Inspect the live editor and export at narrow, typical and 3,440-pixel widths before claiming visual acceptance.
- The other five panoramas use a 50 to 1 aspect ratio. Their rightmost 1,086 pixels match the approved PNGs. Keep the existing Turn artwork as approved.
