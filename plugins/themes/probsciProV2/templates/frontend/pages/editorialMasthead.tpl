{*
 * plugins/themes/probsciProV2/templates/frontend/pages/editorialMasthead.tpl
 *}
{include file="frontend/components/header.tpl"}

<section class="ojs-page">
	<div class="w">
		<div class="ojs-card">
			<nav class="ojs-breadcrumbs" aria-label="Breadcrumb">
				<a href="{url page="index"}">{translate key="common.homePageHeader.altText"}</a>
				<span>/</span>
				<span>{translate key="about.editorialTeam"}</span>
			</nav>
			<h1 class="ojs-page-title">{translate key="about.editorialTeam"}</h1>
			<div class="ojs-prose">
				{$currentContext->getLocalizedData('editorialTeam')|strip_unsafe_html}
			</div>
		</div>
	</div>
</section>

{include file="frontend/components/footer.tpl"}
