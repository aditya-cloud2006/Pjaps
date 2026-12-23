{*
 * plugins/themes/probsciProV2/templates/frontend/pages/issue.tpl
 *}
{include file="frontend/components/header.tpl"}

<section class="ojs-page">
	<div class="w">
		<div class="ojs-card">
			<nav class="ojs-breadcrumbs" aria-label="Breadcrumb">
				<a href="{url page="index"}">{translate key="common.homePageHeader.altText"}</a>
				<span>/</span>
				<a href="{url page="issue" op="archive"}">{translate key="navigation.archives"}</a>
				{if $issue}
					<span>/</span>
					<span>{$issue->getIssueIdentification()|escape}</span>
				{/if}
			</nav>

			{if $issue}
				{include file="frontend/objects/issue_toc.tpl"}
			{else}
				<h1 class="ojs-page-title">{translate key="current.noCurrentIssue"}</h1>
				<p>{translate key="current.noCurrentIssueDesc"}</p>
			{/if}
		</div>
	</div>
</section>

{include file="frontend/components/footer.tpl"}
