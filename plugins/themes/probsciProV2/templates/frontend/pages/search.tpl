{*
 * plugins/themes/probsciProV2/templates/frontend/pages/search.tpl
 *}
{include file="frontend/components/header.tpl"}

<section class="ojs-page">
	<div class="w">
		<div class="ojs-card">
			<h1 class="ojs-page-title">{translate key="common.search"}</h1>
			<form class="cmp_form" method="get" action="{url page="search" op="search"}" onsubmit="var v=this.querySelector('input[name=query]').value.trim();if(/^\d{4}-\d+-\d+-\d+$/.test(v)){event.preventDefault();location.href='{url page="article" op="view" path=""}'+encodeURIComponent(v);}">
				<input type="search" name="query" value="{$query|escape}" placeholder="Search Paper Code (e.g. 2026-3-2-10), title, author, or keyword..." aria-label="{translate key="common.search"}">
				<button type="submit" class="btn solid sm">{translate key="common.search"}</button>
			</form>

			{if $results}
				<div style="margin-top:32px">
					{iterate from=results item=result}
						{assign var="article" value=$result.publishedSubmission}
						{assign var="issue" value=$result.issue}
						{assign var="pub" value=$article->getCurrentPublication()}
						<article class="art">
							<a href="{url page="article" op="view" path=$article->getBestId()}" style="display:flex;justify-content:space-between;align-items:center;padding:20px 0;text-decoration:none;gap:16px">
								<span>
									<span class="t">{$pub->getLocalizedFullTitle()|escape}</span>
									<span class="au">{$pub->getAuthorString()|escape}{if $issue} · {$issue->getIssueIdentification()|escape}{/if}</span>
								</span>
								<span class="btn sm">Read</span>
							</a>
						</article>
					{/iterate}
				</div>
			{elseif $query}
				<p style="margin-top:24px;color:var(--muted)">{translate key="search.noResults"}</p>
			{/if}
		</div>
	</div>
</section>

{include file="frontend/components/footer.tpl"}
