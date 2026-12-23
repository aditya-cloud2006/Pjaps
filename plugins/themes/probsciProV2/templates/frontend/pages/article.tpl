{*
 * plugins/themes/probsciProV2/templates/frontend/pages/article.tpl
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
					<a href="{url page="issue" op="view" path=$issue->getBestIssueId()}">{$issue->getIssueIdentification()|escape}</a>
				{/if}
			</nav>

			{include file="frontend/objects/article_details.tpl"}
		</div>
	</div>
</section>

{include file="frontend/components/footer.tpl"}
