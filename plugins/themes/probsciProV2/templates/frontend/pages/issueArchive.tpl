{*
 * plugins/themes/probsciProV2/templates/frontend/pages/issueArchive.tpl
 *}
{include file="frontend/components/header.tpl"}

<section class="ojs-page">
	<div class="w">
		<div class="ojs-card">
			<nav class="ojs-breadcrumbs" aria-label="Breadcrumb">
				<a href="{url page="index"}">{translate key="common.homePageHeader.altText"}</a>
				<span>/</span>
				<span>{translate key="navigation.archives"}</span>
			</nav>
			<h1 class="ojs-page-title">{translate key="navigation.archives"}</h1>
			<p class="lede">All published issues of {$currentContext->getLocalizedName()|default:"Probecell Science"|escape}.</p>

			<div class="ojs-issues-grid">
				{foreach from=$issues item=issue}
					<div class="ojs-issue-card">
						<div>
							<h3><a href="{url page="issue" op="view" path=$issue->getBestIssueId()}" style="text-decoration:none;color:var(--ink)">{$issue->getIssueIdentification()|escape}</a></h3>
							{if $issue->getDatePublished()}
								<p class="date">Published {$issue->getDatePublished()|date_format:"%B %Y"}</p>
							{/if}
							{if $issue->getLocalizedDescription()}
								<div class="ojs-prose" style="margin-top:10px;font-size:.92rem">{$issue->getLocalizedDescription()|strip_unsafe_html}</div>
							{/if}
						</div>
						<a class="btn sm solid" href="{url page="issue" op="view" path=$issue->getBestIssueId()}">View issue</a>
					</div>
				{/foreach}
			</div>
		</div>
	</div>
</section>

{include file="frontend/components/footer.tpl"}
