{*
 * plugins/themes/probsciProV2/templates/frontend/objects/article_details.tpl
 *}
{assign var="pub" value=$publication|default:$article->getCurrentPublication()}
{assign var="title" value=$pub->getLocalizedFullTitle()}
{assign var="authors" value=$pub->getData('authors')}
{assign var="authorStr" value=$pub->getAuthorString()}
{assign var="doi" value=$pub->getStoredPubId('doi')}
{assign var="pages" value=$pub->getData('pages')}
{assign var="keywords" value=$pub->getLocalizedData('keywords')}
{assign var="abstract" value=$pub->getLocalizedData('abstract')}

<article class="obj_article_details">
	<h1 class="ojs-page-title">{$title|escape}</h1>

	<div class="ojs-meta-bar">
		{if $issue}<span><strong>Issue:</strong> {$issue->getIssueIdentification()|escape}</span>{/if}
		{if $pages}<span><strong>Pages:</strong> {$pages|escape}</span>{/if}
		{if $pub->getData('datePublished')}<span><strong>Published:</strong> {$pub->getData('datePublished')|date_format:"%e %B %Y"}</span>{/if}
		{if $doi}<span><strong>DOI:</strong> <a href="https://doi.org/{$doi|escape}" target="_blank" rel="noopener">{$doi|escape}</a></span>{/if}
	</div>

	{if $authors && $authors|@count > 0}
		<div class="ojs-authors">
			{foreach from=$authors item=author}
				<div class="ojs-author-item">
					<div class="name">{$author->getFullName()|escape}</div>
					{if $author->getLocalizedData('affiliation')}
						<div class="affiliation">{$author->getLocalizedData('affiliation')|escape}</div>
					{/if}
				</div>
			{/foreach}
		</div>
	{/if}

	{if $primaryGalleys || $supplementaryGalleys}
		<div class="ojs-galleys">
			{foreach from=$primaryGalleys item=galley}
				<a class="btn solid sm" href="{url page="article" op="view" path=$article->getBestId()|to_array:$galley->getBestGalleyId()}">
					{$galley->getGalleyLabel()|escape}
				</a>
			{/foreach}
			{foreach from=$supplementaryGalleys item=galley}
				<a class="btn sm" href="{url page="article" op="view" path=$article->getBestId()|to_array:$galley->getBestGalleyId()}">
					{$galley->getGalleyLabel()|escape}
				</a>
			{/foreach}
		</div>
	{/if}

	{if $abstract}
		<div class="ojs-abstract">
			<h2>{translate key="article.abstract"}</h2>
			{$abstract|strip_unsafe_html}
		</div>
	{/if}

	{if $keywords && $keywords|@count > 0}
		<div class="ojs-section">
			<h2>{translate key="article.subject"}</h2>
			<div class="ojs-keywords">
				{foreach from=$keywords item=kw}
					<a class="chip" href="{url page="search" op="search" query=$kw|escape}">{$kw|escape}</a>
				{/foreach}
			</div>
		</div>
	{/if}

	<div class="ojs-cite-box">
		<p class="serif">
			{$authorStr|escape}, {$title|escape}. {$currentContext->getLocalizedName()|escape}{if $issue}, {$issue->getYear()|escape};{$issue->getVolume()|escape}({$issue->getNumber()|escape}){if $pages}:{$pages|escape}{/if}{/if}.{if $doi} DOI: {$doi|escape}{/if}
		</p>
		<button type="button" class="btn sm" data-cite="{$authorStr|escape}, {$title|escape}. {$currentContext->getLocalizedName()|escape}{if $issue}, {$issue->getYear()|escape};{$issue->getVolume()|escape}({$issue->getNumber()|escape}){if $pages}:{$pages|escape}{/if}{/if}.{if $doi} DOI: {$doi|escape}{/if}">
			Copy citation
		</button>
	</div>
</article>
