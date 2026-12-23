{*
 * plugins/themes/probsciProV2/templates/frontend/pages/indexJournal.tpl
 * Pro v2 Homepage integrated with OJS current issue, articles, and archive deck.
 *}
{include file="frontend/components/header.tpl"}

{assign var="journalTitle" value=$currentContext->getLocalizedName()|default:"Probecell Science"}

<div id="story">
	<section class="chapter hero">
		<div class="w">
			<div class="col">
				<h1>
					<span><b style="--i:0">New findings in</b></span>
					<span><b style="--i:1">medical science,</b></span>
					<span><b style="--i:2">open to every</b></span>
					<span><b style="--i:3">reader.</b></span>
				</h1>
				<p class="lede">{$journalTitle|escape} is an open-access, multidisciplinary, peer-reviewed journal publishing original research of high technical quality — with fair, rapid and rigorous peer review for every author.</p>
				<div class="row">
					<a class="btn solid" href="#articles">Browse the latest issue</a>
					<a class="btn" href="{url page="submission" op="wizard"}">Submit an article</a>
				</div>
				<div class="facts">
					<div><b>Open access</b>Free to read, worldwide</div>
					<div><b>Bi-annual</b>March and September</div>
					<div><b>Since 2024</b>Probecell Press</div>
				</div>
			</div>
		</div>
	</section>

	<section class="chapter" id="about">
		<div class="w">
			<div class="col rv">
				<h2>About the journal</h2>
				<p><strong>{$journalTitle|escape}</strong> is an open-access multidisciplinary peer-reviewed journal for scientific articles that describe new findings in the area of medical science.</p>
				<p>The journal publishes research studies that are of high technical quality and useful to the community, rather than making subjective evaluations of potential impact. Its diverse editorial board peer-reviews and publishes all original research studies that meet the journal's high standards of scientific and methodological rigor — providing authors with fair, rapid and rigorous peer review.</p>
				<div class="links">
					<a href="{url page="submission" op="wizard"}">Submit Article</a>
					<a href="{url page="about" op="submissions"}">Authors Guidelines</a>
					<a href="{url page="about" op="submissions"}#downloads">Paper Template</a>
					<a href="{url page="submissions"}">Track Article Status</a>
					<a href="{url page="about"}#review-policy">Review Policy</a>
					<a href="{url page="about"}#ethics-policy">Plagiarism Policy</a>
					<a href="{url page="about" op="editorialTeam"}">Editorial Board</a>
					<a href="{url page="about"}">Scope of the Journal</a>
				</div>
			</div>
		</div>
	</section>

	<section class="chapter" id="issue">
		<div class="w">
			<div class="col rv">
				{if $issue}
					<h2>{$issue->getIssueIdentification()|escape}</h2>
					<div class="issue-line">
						<div class="cov">
							{if $issue->getLocalizedCoverImageUrl()}
								<img src="{$issue->getLocalizedCoverImageUrl()|escape}" alt="Cover of {$journalTitle|escape}, {$issue->getIssueIdentification()|escape}">
							{else}
								<img data-cover src="{$probsciCoverUrl|escape}" alt="Cover of {$journalTitle|escape}, {$issue->getIssueIdentification()|escape}">
							{/if}
							<span>
								<b>PROBECELL<br>SCIENCE</b>
								<span style="position:static;background:none;padding:0;display:block">
									{$issue->getIssueIdentification()|escape}<br>
									ISSN (Online): {$probsciEIssn|escape}
								</span>
							</span>
						</div>
						<p>
							{if $issue->getDatePublished()}Published {$issue->getDatePublished()|date_format:"%e %B %Y"}.<br>{/if}
							Open-access peer-reviewed issue.
						</p>
					</div>
					<div class="row" style="margin-top:36px">
						<a class="btn solid" href="#articles">Read the articles</a>
						<a class="btn" href="{url page="issue" op="view" path=$issue->getBestIssueId()}">Open full issue</a>
					</div>
				{else}
					<h2>Volume 3, Issue 2</h2>
					<div class="issue-line">
						<div class="cov">
							<img data-cover src="{$probsciCoverUrl|escape}" alt="Cover of {$journalTitle|escape}, Volume 3, Issue 2">
							<span>
								<b>PROBECELL<br>SCIENCE</b>
								<span style="position:static;background:none;padding:0;display:block">September 2026, Vol. 3, Issue 2<br>ISSN (Online): {$probsciEIssn|escape}</span>
							</span>
						</div>
						<p>Published 1 September 2026.<br>Online since 1 October 2026.<br>Six original research articles.</p>
					</div>
					<div class="row" style="margin-top:36px"><a class="btn solid" href="#articles">Read the six articles</a></div>
				{/if}
			</div>
		</div>
	</section>
</div>

<section class="pad" id="articles">
	<div class="w">
		<div class="head rv">
			<h2>Recently published</h2>
			<p>Open an article to see its DOI, citation and full text, or enter a Paper Code (e.g. <code>2026-3-2-10</code>).</p>
		</div>
		<form class="cmp_form" method="get" action="{url page="search" op="search"}" onsubmit="var v=this.querySelector('input[name=query]').value.trim();if(/^\d{4}-\d+-\d+-\d+$/.test(v)){event.preventDefault();location.href='{url page="article" op="view" path=""}'+encodeURIComponent(v);}" style="display:flex;flex-wrap:wrap;gap:10px;align-items:center;margin-bottom:20px">
			<input type="search" name="query" placeholder="Enter Paper Code (e.g. 2026-3-2-10), DOI, title or author..." aria-label="Lookup by Paper Code" style="margin:0;flex:1;min-width:220px">
			<button type="submit" class="btn solid sm">Find &amp; Read Paper</button>
		</form>
		<div class="tools" role="group" aria-label="Filter by topic">
			<button type="button" class="chip" data-topic="all" aria-pressed="true">All articles</button>
			<button type="button" class="chip" data-topic="natural-polymers" aria-pressed="false">Natural polymers</button>
			<button type="button" class="chip" data-topic="drug-delivery" aria-pressed="false">Drug delivery</button>
			<button type="button" class="chip" data-topic="pharmacology" aria-pressed="false">Pharmacology</button>
		</div>

		{if $publishedSubmissions && $publishedSubmissions|@count > 0}
			{assign var="totalArts" value=0}
			{foreach from=$publishedSubmissions item=section}
				{assign var="totalArts" value=$totalArts+($section.articles|@count)}
			{/foreach}
			<p id="note" aria-live="polite">All {$totalArts} articles in {if $issue}{$issue->getIssueIdentification()|escape}{else}current issue{/if}.</p>
			<div>
				{foreach from=$publishedSubmissions item=section}
					{foreach from=$section.articles item=article}
						{assign var="pub" value=$article->getCurrentPublication()}
						{assign var="title" value=$pub->getLocalizedFullTitle()}
						{assign var="authors" value=$pub->getAuthorString()}
						{assign var="doi" value=$pub->getStoredPubId('doi')}
						{assign var="pages" value=$pub->getData('pages')}
						{assign var="keywords" value=$pub->getLocalizedData('keywords')}
						{assign var="kwString" value=""}
						{if $keywords}
							{foreach from=$keywords item=kw}{$kwString = "`$kwString` `$kw`"}{/foreach}
						{/if}
						<article class="art rv" data-topic="all natural-polymers drug-delivery pharmacology" data-search="{$title|lower|escape} {$authors|lower|escape} {$kwString|lower|escape}">
							<button type="button" aria-expanded="false">
								<span class="pg">Pages<b>{$pages|default:"—"|escape}</b></span>
								<span>
									<span class="t">{$title|escape}</span>
									<span class="au">{$authors|escape}</span>
								</span>
								<span class="plus" aria-hidden="true">+</span>
							</button>
							<div class="more">
								<div>
									<div class="in-more">
										{if $doi}<p><b>DOI</b> {$doi|escape}</p>{/if}
										<p><b>Access</b> Open access · {$journalTitle|escape}</p>
										<p class="serif">Cite: {$authors|escape}, {$title|escape}. Probecell Sci.{if $issue}, {$issue->getYear()|escape};{$issue->getVolume()|escape}({$issue->getNumber()|escape}){if $pages}:{$pages|escape}{/if}{/if}.{if $doi} DOI: {$doi|escape}{/if}</p>
										<div class="row">
											<a class="btn solid sm" href="{url page="article" op="view" path=$article->getBestId()}">Read article</a>
											<button type="button" class="btn sm" data-cite="{$authors|escape}, {$title|escape}. Probecell Sci.{if $issue}, {$issue->getYear()|escape};{$issue->getVolume()|escape}({$issue->getNumber()|escape}){if $pages}:{$pages|escape}{/if}{/if}.{if $doi} DOI: {$doi|escape}{/if}">Copy citation</button>
										</div>
									</div>
								</div>
							</div>
						</article>
					{/foreach}
				{/foreach}
			</div>
		{else}
			{* Initial Pro v2 Current Issue Display before OJS XML import *}
			<p id="note" aria-live="polite">All 6 articles in Volume 3, Issue 2.</p>
			<div>
				<article class="art rv" data-topic="pharmacology" data-search="network pharmacology chebulagic acid ulcerative colitis yogesh kumar inflammation nf-kb">
					<button type="button" aria-expanded="false"><span class="pg">Pages<b>1–15</b></span><span><span class="t">A Network Pharmacology-Based Investigation into the Mechanism of Chebulagic Acid in the Treatment of Ulcerative Colitis</span><span class="au">Yogesh Kumar</span></span><span class="plus" aria-hidden="true">+</span></button>
					<div class="more"><div><div class="in-more"><p><b>DOI</b> 10.65807/prob.sci.2026.3.2.1</p><p><b>Views</b> 5 (pdf), 279 (html). Open access.</p><p class="serif">Cite: Kumar Y., A Network Pharmacology-Based Investigation into the Mechanism of Chebulagic Acid in the Treatment of Ulcerative Colitis. Probecell Sci., 2026;3(2):1-15.</p>
					<div class="row"><a class="btn solid sm" href="{url page="issue" op="archive"}">Read article</a><button type="button" class="btn sm" data-cite="Kumar Y., A Network Pharmacology-Based Investigation into the Mechanism of Chebulagic Acid in the Treatment of Ulcerative Colitis. Probecell Sci., 2026;3(2):1-15. DOI: 10.65807/prob.sci.2026.3.2.1">Copy citation</button></div></div></div></div>
				</article>
				<article class="art rv" data-topic="natural-polymers drug-delivery" data-search="okra mucilage fenugreek banana peel pectin superdisintegrants paracetamol tablets shiv narayan">
					<button type="button" aria-expanded="false"><span class="pg">Pages<b>16–24</b></span><span><span class="t">Comparative Evaluation of Okra Mucilage, Fenugreek Mucilage, and Banana Peel Pectin as Superdisintegrants in Paracetamol Immediate-Release Tablets</span><span class="au">Shiv Narayan</span></span><span class="plus" aria-hidden="true">+</span></button>
					<div class="more"><div><div class="in-more"><p><b>DOI</b> 10.65807/prob.sci.2026.3.2.2</p><p><b>Views</b> 2 (pdf), 284 (html). Open access.</p><p class="serif">Cite: Narayan S., Comparative Evaluation of Okra Mucilage, Fenugreek Mucilage, and Banana Peel Pectin as Superdisintegrants in Paracetamol Immediate-Release Tablets. Probecell Sci., 2026;3(2):16-24.</p>
					<div class="row"><a class="btn solid sm" href="{url page="issue" op="archive"}">Read article</a><button type="button" class="btn sm" data-cite="Narayan S., Comparative Evaluation of Okra Mucilage, Fenugreek Mucilage, and Banana Peel Pectin as Superdisintegrants in Paracetamol Immediate-Release Tablets. Probecell Sci., 2026;3(2):16-24. DOI: 10.65807/prob.sci.2026.3.2.2">Copy citation</button></div></div></div></div>
				</article>
				<article class="art rv" data-topic="natural-polymers drug-delivery" data-search="caffeine niacinamide curcumin topical gel abelmoschus esculentus mucilage natural polymer archana dermatological">
					<button type="button" aria-expanded="false"><span class="pg">Pages<b>25–34</b></span><span><span class="t">Development and Pharmaceutical Evaluation of a Caffeine, Niacinamide and Curcumin-Loaded Topical Gel Using <em>Abelmoschus esculentus</em> Mucilage as a Natural Polymer</span><span class="au">Archana</span></span><span class="plus" aria-hidden="true">+</span></button>
					<div class="more"><div><div class="in-more"><p><b>DOI</b> 10.65807/prob.sci.2026.3.2.3</p><p><b>Views</b> 7 (pdf), 320 (html). Open access.</p><p class="serif">Cite: Archana, Development and Pharmaceutical Evaluation of a Caffeine, Niacinamide and Curcumin-Loaded Topical Gel Using Abelmoschus esculentus Mucilage as a Natural Polymer. Probecell Sci., 2026;3(2):25-34.</p>
					<div class="row"><a class="btn solid sm" href="{url page="issue" op="archive"}">Read article</a><button type="button" class="btn sm" data-cite="Archana, Development and Pharmaceutical Evaluation of a Caffeine, Niacinamide and Curcumin-Loaded Topical Gel Using Abelmoschus esculentus Mucilage as a Natural Polymer. Probecell Sci., 2026;3(2):25-34. DOI: 10.65807/prob.sci.2026.3.2.3">Copy citation</button></div></div></div></div>
				</article>
				<article class="art rv" data-topic="natural-polymers drug-delivery" data-search="sapindus mukorossi aqueous extract stabilized topical emulsion soapnut nishant johri sarvesh bhargava">
					<button type="button" aria-expanded="false"><span class="pg">Pages<b>35–46</b></span><span><span class="t">Development and Pharmaceutical Evaluation of a <em>Sapindus mukorossi</em> Aqueous Extract-Stabilized Topical Emulsion</span><span class="au">Nishant Johri; Sarvesh Bhargava</span></span><span class="plus" aria-hidden="true">+</span></button>
					<div class="more"><div><div class="in-more"><p><b>DOI</b> 10.65807/prob.sci.2026.3.2.4</p><p><b>Views</b> 4 (pdf), 268 (html). Open access.</p><p class="serif">Cite: Johri N., Bhargava S., Development and Pharmaceutical Evaluation of a Sapindus mukorossi Aqueous Extract-Stabilized Topical Emulsion. Probecell Sci., 2026;3(2):35-46.</p>
					<div class="row"><a class="btn solid sm" href="{url page="issue" op="archive"}">Read article</a><button type="button" class="btn sm" data-cite="Johri N., Bhargava S., Development and Pharmaceutical Evaluation of a Sapindus mukorossi Aqueous Extract-Stabilized Topical Emulsion. Probecell Sci., 2026;3(2):35-46. DOI: 10.65807/prob.sci.2026.3.2.4">Copy citation</button></div></div></div></div>
				</article>
				<article class="art rv" data-topic="natural-polymers drug-delivery" data-search="dissolution paracetamol immediate-release tablets natural polymers crospovidone karan kumar dharme hina sahu">
					<button type="button" aria-expanded="false"><span class="pg">Pages<b>47–54</b></span><span><span class="t">Comparative Dissolution Profiles of Paracetamol Immediate-Release Tablets Containing Different Concentrations of Natural Polymers and Crospovidone</span><span class="au">Karan Kumar Dharme; Hina Sahu</span></span><span class="plus" aria-hidden="true">+</span></button>
					<div class="more"><div><div class="in-more"><p><b>DOI</b> 10.65807/prob.sci.2026.3.2.5</p><p><b>Views</b> 20 (pdf), 350 (html). Open access.</p><p class="serif">Cite: Dharme K.K., Sahu H., Comparative Dissolution Profiles of Paracetamol Immediate-Release Tablets Containing Different Concentrations of Natural Polymers and Crospovidone. Probecell Sci., 2026;3(2):47-54.</p>
					<div class="row"><a class="btn solid sm" href="{url page="issue" op="archive"}">Read article</a><button type="button" class="btn sm" data-cite="Dharme K.K., Sahu H., Comparative Dissolution Profiles of Paracetamol Immediate-Release Tablets Containing Different Concentrations of Natural Polymers and Crospovidone. Probecell Sci., 2026;3(2):47-54. DOI: 10.65807/prob.sci.2026.3.2.5">Copy citation</button></div></div></div></div>
				</article>
				<article class="art rv" data-topic="natural-polymers drug-delivery" data-search="mucoadhesive buccal film natural polymers okra fenugreek soumya mishra benzydamine">
					<button type="button" aria-expanded="false"><span class="pg">Pages<b>55–64</b></span><span><span class="t">Development and Pharmaceutical Evaluation of a Mucoadhesive Buccal Film Using Natural Polymers</span><span class="au">Soumya Mishra</span></span><span class="plus" aria-hidden="true">+</span></button>
					<div class="more"><div><div class="in-more"><p><b>DOI</b> 10.65807/prob.sci.2026.3.2.6</p><p><b>Views</b> 2 (pdf), 306 (html). Open access.</p><p class="serif">Cite: Mishra S., Development and Pharmaceutical Evaluation of a Mucoadhesive Buccal Film Using Natural Polymers. Probecell Sci., 2026;3(2):55-64.</p>
					<div class="row"><a class="btn solid sm" href="{url page="issue" op="archive"}">Read article</a><button type="button" class="btn sm" data-cite="Mishra S., Development and Pharmaceutical Evaluation of a Mucoadhesive Buccal Film Using Natural Polymers. Probecell Sci., 2026;3(2):55-64. DOI: 10.65807/prob.sci.2026.3.2.6">Copy citation</button></div></div></div></div>
				</article>
			</div>
		{/if}

		<div id="none"><p>No article carries that tag.</p><button type="button" class="btn sm" id="reset">Show all articles</button></div>
		<div class="desk rv"><div><h3>Message from the Editor's Desk</h3><p>Volume 3, Issue 2</p></div><a class="btn" href="{$probsciThemePath}/assets/downloads/E_Msg_3_2.pdf" target="_blank" rel="noopener">Read the editor's message</a></div>
		<div class="tags rv"><span>Relevant tags</span><button type="button" class="chip">natural polymer</button><button type="button" class="chip">paracetamol</button><button type="button" class="chip">okra mucilage</button><button type="button" class="chip">fenugreek mucilage</button><button type="button" class="chip">superdisintegrants</button><button type="button" class="chip">topical gel</button><button type="button" class="chip">curcumin</button><button type="button" class="chip">buccal film</button><button type="button" class="chip" data-q="mucoadhesive">mucoadhesion</button><button type="button" class="chip">dissolution</button><button type="button" class="chip">crospovidone</button><button type="button" class="chip">ulcerative colitis</button><button type="button" class="chip">chebulagic acid</button><button type="button" class="chip">soapnut</button><button type="button" class="chip" data-q="banana peel pectin">banana pectin</button><button type="button" class="chip">immediate-release</button></div>
	</div>
</section>

<div class="marq" aria-hidden="true"><div><span>Open access</span><i></i><span>Peer reviewed</span><i></i><span>Medical science</span><i></i><span>Published bi-annually</span><i></i><span>E-ISSN {$probsciEIssn|escape}</span><i></i><span>Open access</span><i></i><span>Peer reviewed</span><i></i><span>Medical science</span><i></i><span>Published bi-annually</span><i></i><span>E-ISSN {$probsciEIssn|escape}</span><i></i><span>Open access</span><i></i><span>Peer reviewed</span><i></i><span>Medical science</span><i></i><span>Published bi-annually</span><i></i><span>E-ISSN {$probsciEIssn|escape}</span><i></i><span>Open access</span><i></i><span>Peer reviewed</span><i></i><span>Medical science</span><i></i><span>Published bi-annually</span><i></i><span>E-ISSN {$probsciEIssn|escape}</span><i></i></div></div>

<section class="pad dark" id="authors">
	<div class="w">
		<div class="head rv"><h2>Publish where every reader<br>can reach it.</h2><p>From manuscript to open-access publication in three steps.</p></div>
		<div class="line"><i></i></div>
		<div class="steps">
			<div class="step"><h3>Submit your manuscript</h3><p>Send your original research in medical science to the editorial office, prepared with the journal's paper template and author guidelines.</p></div>
			<div class="step"><h3>Fair, rigorous peer review</h3><p>The diverse editorial board reviews every study for scientific and methodological rigor — judged on technical quality, not predicted impact.</p></div>
			<div class="step"><h3>Open-access publication</h3><p>Accepted articles are published online in the March or September issue, free for anyone in the world to read and cite.</p></div>
		</div>
		<a class="btn" href="{url page="submission" op="wizard"}">Submit manuscript online</a>
	</div>
</section>

<section class="pad" id="archives">
	<div class="w">
		<div class="head rv"><h2>Latest issues</h2><p>Drag the covers, or use the arrows.</p></div>
		<div class="deck">
			{if $probsciAllIssues && $probsciAllIssues|@count > 0}
				{assign var="palettes" value=[
					['#2340e8','#00a389'],
					['#0c1230','#2340e8'],
					['#8a4b00','#e08a10'],
					['#00564a','#00a389'],
					['#8f1f3f','#e4476b'],
					['#2b3152','#66709c']
				]}
				{foreach from=$probsciAllIssues item=iss name=deckLoop}
					{assign var="idx" value=$smarty.foreach.deckLoop.index % 6}
					<a href="{url page="issue" op="view" path=$iss->getBestIssueId()}" style="--a:{$palettes[$idx][0]};--b:{$palettes[$idx][1]}" draggable="false">
						<strong>{$iss->getDatePublished()|date_format:"%B<br>%Y"|default:$iss->getYear()}</strong>
						<span>{$journalTitle|escape}<br><b>Vol. {$iss->getVolume()|escape}({$iss->getNumber()|escape})</b></span>
					</a>
				{/foreach}
			{else}
				<a href="#articles" style="--a:#2340e8;--b:#00a389" draggable="false"><strong>September<br>2026</strong><span>Probecell Science<br><b>6 articles</b></span></a>
				<a href="{url page="issue" op="archive"}" style="--a:#0c1230;--b:#2340e8" draggable="false"><strong>March<br>2026</strong><span>Probecell Science<br><b>5 articles</b></span></a>
				<a href="{url page="issue" op="archive"}" style="--a:#8a4b00;--b:#e08a10" draggable="false"><strong>September<br>2025</strong><span>Probecell Science<br><b>5 articles</b></span></a>
				<a href="{url page="issue" op="archive"}" style="--a:#00564a;--b:#00a389" draggable="false"><strong>March<br>2025</strong><span>Probecell Science<br><b>5 articles</b></span></a>
				<a href="{url page="issue" op="archive"}" style="--a:#8f1f3f;--b:#e4476b" draggable="false"><strong>September<br>2024</strong><span>Probecell Science<br><b>5 articles</b></span></a>
				<a href="{url page="issue" op="archive"}" style="--a:#2b3152;--b:#66709c" draggable="false"><strong>March<br>2024</strong><span>Probecell Science<br><b>5 articles</b></span></a>
			{/if}
		</div>
		<div class="ctrl"><button type="button" class="icon" id="prev" aria-label="Newer issue">←</button><button type="button" class="icon" id="next" aria-label="Older issue">→</button></div>
	</div>
</section>

<section class="pad" id="particulars" style="padding-top:20px">
	<div class="w">
		<div class="two">
			<div class="rv">
				<h2>Journal particulars</h2>
				<dl>
					<div><dt>Title</dt><dd>{$journalTitle|escape}</dd></div>
					<div><dt>Frequency</dt><dd>Bi-Annually</dd></div>
					<div><dt>ISSN (Online)</dt><dd>{$probsciEIssn|escape}</dd></div>
					<div><dt>Publisher</dt><dd>Probecell Press
						<small>Publisher Representative: Dr. Akanksha Jain · Vardhman Heights, G.E. Road, Durg–Dalli-Rajhara Road, Ganjpara, Durg, Chhattisgarh – 491001, India</small>
						<small>Email: <a href="mailto:akankshanakhat@gmail.com">akankshanakhat@gmail.com</a> · Telephone: +91-9827960143</small></dd></div>
					<div><dt>Chief Editor</dt><dd>Dr. Vinod D. Rangari
						<small>Professor, SLT Institute of Pharmaceutical Sciences, Guru Ghasidas Vishwavidyalaya, Bilaspur, Chhattisgarh, India</small></dd></div>
					<div><dt>Starting Year</dt><dd>2024</dd></div>
					<div><dt>Subject</dt><dd>Medical Science</dd></div>
					<div><dt>Language</dt><dd>English</dd></div>
					<div><dt>Publication Format</dt><dd>Online</dd></div>
					<div><dt>Email</dt><dd><a href="mailto:{$probsciSubmitEmail|escape}">{$probsciSubmitEmail|escape}</a></dd></div>
					<div><dt>Mobile</dt><dd>+91-7415211131</dd></div>
					<div><dt>Website</dt><dd><a href="{url page="index"}">www.probsci.com</a></dd></div>
				</dl>
			</div>
			<div class="rv">
				<h2>Popular articles</h2>
				<ol>
					<li><a href="{url page="search" op="search" query="Premenstrual Syndrome"}">Association Between Junk Food Consumption Patterns and the Severity of Premenstrual Syndrome</a></li>
					<li><a href="{url page="search" op="search" query="Bilayer Tablets"}">Bilayer Tablets in Controlled Drug Delivery: A Comprehensive Review of Modern Formulation Strategies</a></li>
					<li><a href="{url page="search" op="search" query="Intranasal Drug Delivery"}">Recent Advancement in Drug Development for Intranasal Drug Delivery System</a></li>
					<li><a href="{url page="search" op="search" query="Mouth Dissolving Tablets"}">A Review on Advancement of Mouth Dissolving Tablets</a></li>
					<li><a href="{url page="search" op="search" query="Non-Alcoholic Fatty Liver Disease"}">A Comprehensive Review on Non-Alcoholic Fatty Liver Disease (NAFLD): Clinical Advancement and Drug Treatments</a></li>
					<li><a href="{url page="search" op="search" query="Hepatocellular Carcinoma"}">Current Trends in the Treatment of Hepatocellular Carcinoma: Clinical Applications and Advancement</a></li>
				</ol>
			</div>
		</div>
		<div class="quick rv" id="resources">
			<a href="{url page="submission" op="wizard"}">Submit Article</a>
			<a href="{url page="about" op="submissions"}">Author's Guidelines</a>
			<a href="{$probsciThemePath}/assets/downloads/Paper_Template.docx" target="_blank" rel="noopener">Paper Template</a>
			<a href="{$probsciThemePath}/assets/downloads/Copyright_Transfer_Form.docx" target="_blank" rel="noopener">Copyright Form</a>
			<a href="{url page="about" op="submissions"}#apc">Processing Charges</a>
			<a href="{url page="about" op="editorialTeam"}">Editorial Board</a>
			<a href="{url page="about"}#indexing">Indexing Information</a>
			<a href="{url page="issue" op="archive"}">Archives</a>
		</div>
	</div>
</section>

{include file="frontend/components/footer.tpl"}
