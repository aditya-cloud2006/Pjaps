{*
 * plugins/themes/probsciProV2/templates/frontend/components/footer.tpl
 *}
	</main>

	{assign var="journalTitle" value=$currentContext->getLocalizedName()|default:"Probecell Science"}
	<footer id="contact">
		<div class="w fgrid">
			<div>
				<h3>{$journalTitle|escape}</h3>
				<p>Open-access multidisciplinary peer-reviewed journal of medical science.</p>
				<p>E-ISSN: {$probsciEIssn|escape}. Bi-annual, online.<br>Published by Probecell Press, Durg, Chhattisgarh, India.</p>
			</div>
			<div>
				<h3>For authors</h3>
				<ul>
					<li><a href="{url page="submission" op="wizard"}">Submit article</a></li>
					<li><a href="{url page="submissions"}">Track article status</a></li>
					<li><a href="{url page="about" op="submissions"}">Author's guidelines</a></li>
					<li><a href="{url page="about" op="submissions"}#apc">Article processing charge</a></li>
					<li><a href="{url page="about"}#review-policy">Review policy</a></li>
					<li><a href="{url page="about" op="submissions"}#downloads">Downloads</a></li>
					<li><a href="{url page="issue" op="archive"}">Archives</a></li>
				</ul>
			</div>
			<div>
				<h3>Contact</h3>
				<p>Probecell Press, Vardhman Heights, G.E. Road, Durg–Dalli-Rajhara Rd, Ganjpara, Durg, Chhattisgarh, PIN: 491001</p>
				<p>Email: <a href="mailto:{$probsciSubmitEmail|escape}">{$probsciSubmitEmail|escape}</a><br>
				Mobile: <a href="tel:+917415211131">+91-7415211131</a><br>
				Website: <a href="{url page="index"}">www.probsci.com</a></p>
			</div>
		</div>
		<div class="big" aria-hidden="true">Probecell</div>
		<div class="w legal">© Probecell Press. {$journalTitle|escape} (E-ISSN: {$probsciEIssn|escape}) · Powered by Open Journal Systems</div>
	</footer>

	<dialog aria-label="Search articles">
		<input id="q" type="search" placeholder="Search title, author or keyword" autocomplete="off">
		<div id="results"></div>
	</dialog>
	<div id="toast" role="status" aria-live="polite"></div>

	{load_script context="frontend"}
</body>
</html>
