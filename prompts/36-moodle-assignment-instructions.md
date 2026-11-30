# 36 - Official Moodle instructions for Assignment 02

| Field | Value |
|---|---|
| Timestamp (UTC) | 2026-11-30T15:56:46Z |
| Milestone | 8 |
| Source | Development (operator) session on the first computer, local transcript |
| Type | Typed/pasted prompt (two pasted blocks: the request, then the lecturer's Moodle text). The CLI's invisible `<pasted_content>` wrapper tags (and the newline directly inside each tag) were removed; the text between them is verbatim; the blank lines between the two blocks are kept |
| Redactions | 1: the lecturer's e-mail address in the Moodle text, replaced by `[REDACTED: lecturer e-mail address]` (policy in `README.md`) |

**Prompt (verbatim):**

~~~~text
Below are the official Assignment 02 instructions copied directly from the lecturer's Moodle page.

Treat these instructions as an authoritative source for the academic assignment.

Please:

Save the original instructions locally for future reference.

Cross-reference them with the course materials you have already reviewed.

Update the assignment requirements analysis and requirements traceability matrix.

Distinguish mandatory requirements from recommendations.

Identify any additional deliverables, submission requirements, grading criteria, or constraints.

Do not invent a grading rubric or submission deadline if they are not explicitly provided.

Update the expert committee's requirements and draft PRD accordingly.

Preserve this prompt in the existing prompt documentation directory, following the established conventions.

We are currently finalizing our project topic. I will provide the selected topic in my next message.

Do not select a topic yourself, finalize the topic-specific PRD, or begin writing the academic report until I provide our decision.

For now, complete the requirements analysis using the following official Moodle instructions:


שלום לכולם,

מטלה 02 היא המשך טבעי של מטלה 01 ושל שני השיעורים האחרונים: הפעם אתם לא רק מובילים LLM אחד, אלא מנהלים צוות של סוכני AI שמפיק עבורכם מסמך מקצועי ברמת הוצאה לאור. בעולם שבו כל אחד יכול לייצר PDF בלחיצה, הערך שלכם כאנשי מקצוע וכמנהלים נמדד ביכולת לאפיין, להוביל צוות, לבקר ולדייק את התוצר. ראו במשימה זו הזדמנות לקחת בעלות מלאה על תהליך הייצור שלכם.

מסמכים מצורפים למטלה

הגדרת מטלה - מצורפת למטלה זו כקובץ. הקובץ הוא רק דרישות הכרחיות אך עליכם לפתח אותם ליצירתיות האישית והמחשבה המקורית שלכם. מחשבה מקורית, למשל, נמדדת בשונות שלכם משאר הקבוצות האחרות. ברור כי התוכן יהיה שונה, אך הדגש פה הוא על העיצוב, היצירה, המבנה, הדיוק הטכני (למשל הקפדה על שילוב עברית אנגלית נכון).

למען הנוחות, מצורפת למטלה זו גם חוברת המציגה יצור מסמך באמצעות VIBECODING. בחלק א שלה מסבירה מה זה דוח מכין, ובחלק השני שלה מסבירה כיצד לייצר את הדוח מכין באמצעות VIBE CODING. אתם יכולים לקבל השראה כיצד לבצע את מטלה 02 באמצעות ההסברים והPROMPT-ים של החלק השני בחוברת המצורפת.

הובלת צוות הסוכנים והתוצר ב-GitHub הפעלת צוות סוכנים: לפני שמתחילים, ודאו שאתם מצליחים להפעיל צוות סוכנים.
מי שעובד עם Antigravity – עבדו לפי ההנחיות בקובץ Multi-Agent-With-Antigravity.pdf המסבירות שימוש של ריבוי סוכני AI על בסיס המאגר https://github.com/rmisegal/agy-multi-agent-mesh.git.
מי שעובד עם Claude Code – קראו את Multi-Agent-With-Claude.pdf המצורפת למטלה זו
ועדת מומחים ו-PRD: מומלץ לבקש מה-LLM לבנות ועדת מומחים שתגדיר קריטריונים ודרישות לדוח מכין ברמה הגבוהה ביותר, על בסיס החוברת, סיכומי השיעורים ובעיקר החזון שלכם. מסמך הוועדה הוא ה-PRD שלכם.

צוות כתיבה ובקרת איכות: בנו כמה סוכנים, כל אחד בתפקידו, ובנו אותם כ-Skills. מנו סוכני בקרת איכות – אחד שמגלה תקלות (Detector) ואחד שמתקן (Fixer) – והפעילו ביקורת "צוות אדום" אוטומטית בין הסוכנים. על כל תקלה שתמצאו בעצמכם, בצעו "חקר אירוע" עם הסוכן: למה קרתה, ולמה לא התגלתה.

מבנה פרויקט LATEX: הPDF שאתם מייצרים הוא פרויקט – קובץ ראשי וקובץ .tex נפרד לכל פרק, תבנית CLS, ותיקיות מסודרות. גרפים ייווצרו בקוד Python.
אין להשתמש בתמונות מהאינטרנט שיש עליהן זכויות יוצרים; העדיפו איורים מקוד (TikZ ודומיו).

תיעוד תהליך ההנדסה (Prompts): חלק מהותי מהציון הוא היכולת לנהל שיח הנדסי נכון מול הסוכנים. חובה לכלול ב-GitHub תיקייה ייעודית שתכיל את קובצי הפרומפטים שבאמצעותם הנחיתם את הסוכנים, ואת קובצי ה-Skills שבניתם.

Repository חדש: פתחו Repository חדש למטלה זו – אל תערבבו עם מטלה 01. העלו את כל פרויקט הלטך (המקורות, התבנית, האיורים, קוד ה-Python) ואת קובץ ה-PDF המוגמר.

קובץ README מקצועי ואינפורמטיבי: בשורש ה-Repository חובה להציב קובץ README.md. הנחו את ה-LLM לשלב בתוך ה-README צילומי מסך והמחשות ויזואליות (עמודים מתוך הדוח, איורים וגרפים, וצוות הסוכנים בפעולה). הקפידו על נראות ברורה שמציגה את עומק העבודה.

מעבר לדרישות הסף: ההנחיות היבשות הן תנאי הכרחי אך לא מספיק. הביאו לידי ביטוי את החשיבה הביקורתית, החדשנות, המקוריות והקול האישי שלכם. אתם שולטים בטכנולוגיה – לא היא בכם: קבעו בעצמכם את העיצוב, הצבעים והוויזואליזציה, ואל תסתפקו בברירת המחדל של המודל.

ניהול משאבים: עבודה עם כמה סוכנים צורכת זיכרון וטוקנים. בחרו מודל שמתאים למשימה, פזרו את העבודה בין מודלים, עקבו אחרי מגבלות השימוש – ואל תחכו לערב האחרון, כי בעבודה מרובת סוכנים קורות תקלות טכניות.

פרוטוקול הגשה ומשמעת מקצועית בעולם הנדסי וניהולי אמיתי, דיוק בפרוטוקול ובהוראות ההגשה הוא חלק בלתי נפרד מאיכות התוצר. אנא הקפידו על הסעיפים הבאים:

הגשה בזוגות: המטלה מוגשת בזוגות. הגשה ביחיד מותרת רק כאשר מספר הסטודנטים אי-זוגי; שתי הגשות ביחיד במקום זוג יקבלו כל אחת מחצית הציון.
זמינות ה-Repository ב-GitHub: יש להגיש את הפרויקט ב-GitHub ולוודא שיתוף מלא של המרצה: [REDACTED: lecturer e-mail address] (או לפתוח Repository ציבורי). שימו לב: פרויקט שלא יהיה נגיש וזמין לבדיקה במועד ההגשה יקבל ציון 0. בדקו את ההרשאות מראש.
אחריות הגשה אישית במודל: אף שהעבודה נעשית בצוותים, כל סטודנט וסטודנטית חייבים להגיש את הקובץ בנפרד במודל. חלון הזמן נמדד פרטנית. לא תתקבל הסתמכות על הגשת שותף במקרה של כשל טכני אישי.
קוד זיהוי קבוצתי: השתמשו באותו שם קבוצה ייחודי בן 8 תווים בדיוק (ללא רווחים) שהגדרתם במטלה 01 – הוא מלווה אתכם לאורך כל הסמסטר (למשל: biu-rl07).
קובץ הדיווח (PDF בלבד): למטלה מצורפת תבנית Word ייעודית. מלאו את הפרטים בשדות המוגדרים מבלי לשנות את העימוד או להוסיף טקסטים חופשיים, ושמרו כקובץ PDF. שם הקובץ המחייב: xxxxxxxx-ex02.pdf (כאשר xxxxxxxx הוא קוד הקבוצה). שימו לב: הגשה בפורמט Word אינה קבילה ותגרור הפחתה אוטומטית של 30 נקודות.
הערכה וביקורת עצמית (ציון עצמי מומלץ): כחלק מתהליך הלמידה של "צוות אדום" וראייה מפוכחת של התוצר, עליכם להגדיר ציון עצמי מומלץ להגשה. קחו בחשבון שרמת הדקדוק בבדיקה נגזרת ישירות מהציון שבחרתם:
בחירה בציון 100 תפעיל בדיקת עומק קפדנית ביותר של מנגנון הבדיקה מבוסס ה-LLM על כל פרט קטן.
בחירה בציון מתון (כגון 60) תזכה לבדיקה גמישה ומכילה בהתאם להיגיון הכללי של העבודה, אך ככל שהתוצר היה ראוי ליותר – הציון הסופי ייגזר מהערכת החסר. בצעו הערכת אמת שקולה.
מועד ההגשה ומדיניות איחורים: מועד ההגשה: שבועיים מיום מתן המטלה – [תאריך ושעה מדויקים יפורסמו במודל]. ניתן להגיש באיחור במחיר של 5 נקודות לכל 24 שעות של עיכוב.
אישורים חריגים ושמירה על צנעת הפרט: אישורים על איחור מוצדק (מילואים, לידה וכד') יתקבלו אך ורק אם הונפקו על ידי הגורמים המוסמכים באוניברסיטה (דקאנט הסטודנטים או מזכירות המחלקה). אין להעלות מסמכים רפואיים או אישיים – המרצה אינו מוסמך לעיין בהם וצירופם פוגע בפרטיותכם. מסמך שאינו אישור רשמי של האוניברסיטה לא ייבדק. כלל ההגשות החריגות שאושרו כחוק ייבדקו במרוכז בסיום הקורס, במועד סגירת הציונים.
קחו אחריות, הפעילו שיקול דעת ניהולי, וצרו תוצר שתוכלו להתגאות בו.
~~~~
