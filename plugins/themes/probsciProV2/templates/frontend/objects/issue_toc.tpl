{*
 * plugins/themes/probsciProV2/templates/frontend/objects/issue_toc.tpl
 *}
<div class="obj_issue_toc">
	<h1 class="ojs-page-title">{$issue->getIssueIdentification()|escape}</h1>
	<div class="ojs-meta-bar">
		{if $issue->getDatePublished()}<span><strong>Published:</strong> {$issue->getDatePublished()|date_format:"%e %B %Y"}</span>{/if}
		<span><strong>ISSN (Online):</strong> {$probsciEIssn|escape}</span>
	</div>
	{if $issue->getLocalizedDescription()}
		<div class="ojs-prose" style="margin-bottom:24px">{$issue->getLocalizedDescription()|strip_unsafe_html}</div>
	{/if}

	{foreach from=$publishedSubmissions item=section}
		{if $section.title}
			<h2 style="margin:28px 0 12px;font-size:1.35rem">{$section.title|escape}</h2>
		{/if}
		<div>
			{foreach from=$section.articles item=article}
				{assign var="pub" value=$article->getCurrentPublication()}
				{assign var="title" value=$pub->getLocalizedFullTitle()}
				{assign var="authors" value=$pub->getAuthorString()}
				{assign var="doi" value=$pub->getStoredPubId('doi')}
				{assign var="pages" value=$pub->getData('pages')}
				<article class="art">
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
								<p class="serif">Cite: {$authors|escape}, {$title|escape}. {$currentContext->getLocalizedName()|escape}, {$issue->getYear()|escape};{$issue->getVolume()|escape}({$issue->getNumber()|escape}){if $pages}:{$pages|escape}{/if}.{if $doi} DOI: {$doi|escape}{/if}</p>
								<div class="row">
									<a class="btn solid sm" href="{url page="article" op="view" path=$article->getBestId()}">Read article</a>
									<button type="button" class="btn sm" data-cite="{$authors|escape}, {$title|escape}. {$currentContext->getLocalizedName()|escape}, {$issue->getYear()|escape};{$issue->getVolume()|escape}({$issue->getNumber()|escape}){if $pages}:{$pages|escape}{/if}.{if $doi} DOI: {$doi|escape}{/if}">Copy citation</button>
								</div>
							</div>
						</div>
					</div>
				</article>
			{/foreach}
		</div>
	{/foreach}
</div>
