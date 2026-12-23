{*
 * plugins/themes/probsciProV2/templates/frontend/pages/navigationMenuItem.tpl
 * Renders OJS Custom / Static Pages (Policies, Indexing, Guidelines, Downloads, Corrigendum, etc.)
 *}
{include file="frontend/components/header.tpl"}

<section class="ojs-page">
	<div class="w">
		<div class="ojs-card">
			<nav class="ojs-breadcrumbs" aria-label="Breadcrumb">
				<a href="{url page="index"}">{translate key="common.homePageHeader.altText"}</a>
				<span>/</span>
				<span>{$title|escape}</span>
			</nav>
			<h1 class="ojs-page-title">{$title|escape}</h1>
			<div class="ojs-prose">
				{$content|strip_unsafe_html}
			</div>
		</div>
	</div>
</section>

{include file="frontend/components/footer.tpl"}
