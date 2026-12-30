Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609462;
	b=eyZVhHVoQIGgtclAnUUcTYa0i5CNd71GdoQj1za2VgC0qZ0ow+kLJGCNuy9WWsNzePpk
	 6FGkF9vFMe8UVcPI4Ab8UeZfbWHMAZXl3OPyIYRkq7XNOhFfWAlPZvbEsDzO8E1nMu7PB
	 tp9dir2vYm8IKZ9DKc+o9/PnYbbzUbqgn2TUV9iPlceO4SXIqMj9VAGoV9PaAHiKgcHMn
	 IM8P3J17tOQXXxas8jBNgu76owiFohGEsQO2T7H1xbffJH/5kn2+hR/eMaiT3TiTxMOiv
	 SH4jfec6FdqxkMA0ROAlaVkLn1y0g3BAt0gWGmRrDVPOhJM2zt+Bb5A6Qt4lHl7Yzmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uDkkYEYlv8XVPz7AimEfKdgY8yYL1jl3bs5DXwFcTBY=;
	b=czywipRT3sRSo77M/3DtN3PGMEazJ1AzRRsq8AXQOPRsnF/dA1jdoW1NOdu9xZ1MvxN2
	 TTDTNj1+vFzjBlKW/AvERNOksiohB9fXI37X6Y77l0dz5NYMZFwoYk1wylZVl7gQmxtGW
	 inFN/vVUtsntP6XQbvGQTkqjFaxVJctPOywLYDTzBFy5R73PGregv7zlyYETGcl0BfJGp
	 HJZVSp5fzlV/DzdmqMwZJWvdjkMDV15cqHrKJl+h+gKbsoa6LXQBXh/td5z/6fx/ZLFA3
	 WI+KX7vtc1RO+mM+i+3bvG+MuEZE1KUACm9N+LGkE0W+xcpodmUL7AY1Ku1/DYhZLgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3sz9++h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75940606A31F;
	Wed, 30 Dec 2026 05:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3sz9++h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05A991F000D9;
	Wed, 30 Dec 2026 05:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798609462;
	bh=uDkkYEYlv8XVPz7AimEfKdgY8yYL1jl3bs5DXwFcTBY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W3sz9++hTV0sFlnNQJNOS2jqZCWRa3rZ2BUUdu8FYCdNKfzs5JWZUq4kAPPo8fsBH
	 2cXYgRRBR+ckRwsRSqKl9QVKUW8W1eBrGwrvBayNJtwRPb/4u0PY+8+HKcnK3Miz4B
	 HXAQX3kwHiVUWDXZ6I6zLlNZ1vJQgFhvDRguJTijtmPW/IY8FbbIsE+vG5c81gvX7I
	 cTA6d/odcvmk4gIkPCT38tcR7ulqWOcq1nVPZyAdaAtef42mGZ23as9IgV9qVEwqIA
	 9aF8cXgGsWIQpr4AJPvOh1iq5Ugy7pMxelpMFIZkWUmQSgx47BnQjoia0UTphGf5JL
	 kYG4U0bKfN5Ng==
Message-ID: <sashiko-outbox-292320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] remoteproc: qcom: pas: reassign SM8650 MPSS memory on
 restart
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sirius Crimson" <crimson1984@foxmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
In-Reply-To: <20261230-sm8650-pas-dsm-ssr-v1-1-9a099f301130@foxmail.com>
References: <20261230-sm8650-pas-dsm-ssr-v1-1-9a099f301130@foxmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 05:44:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] remoteproc: qcom: pas: qcom_pas_start() reclaims memory
  without full shutdown
- [Medium] remoteproc: qcom: pas: qcom_pas_reclaim_memory() runs after
  failed shutdown
- [Low] remoteproc: qcom: pas: qcom_pas_probe() hardcodes SM8650
  compatible check
- [Low] remoteproc: qcom: pas: missing Fixes trailer for SM8650 MPSS
  reset fix
--

commit 4fd909a73d3a06981887a06eb41f5a9533b25a41
Author: Sirius Crimson <crimson1984@foxmail.com>

> remoteproc: qcom: pas: reassign SM8650 MPSS memory on restart
>
> On Qualcomm SM8650 (tested on Xiaomi MIX Flip), leaving the two MPSS
> DSM regions (mpss_dsm_mem, mpss_dsm_mem_2) and qlink_logging_mem
> assigned to QCOM_SCM_VMID_MSS_MSA across a modem shutdown causes the
> SoC to reset shortly after the next modem boot, before the QMI
> handshake begins.
>
> Stock SM8650 firmware expects these regions to be reclaimed back to
> QCOM_SCM_VMID_HLOS when the modem stops and reassigned to
> QCOM_SCM_VMID_MSS_MSA before the modem is authenticated and started
> again.
>
> Split reserved-memory resolution from SCM ownership transfer and tie
> SM8650 MPSS region assignment to the remoteproc start/stop lifecycle:
>
> - Resolve the shared/assigned reserved-memory regions once at probe in
>   qcom_pas_init_assign_memory_region().
> - Add region_assign_on_ssr to struct qcom_pas_data/struct qcom_pas and
>   enable it only for sm8650_mpss_resource when the primary compatible
>   is "qcom,sm8650-mpss-pas", so fallback compatibles (SDX75, Hawi)
>   keep probe-lifetime assignment.
> - Assign HLOS -> MSS_MSA in qcom_pas_start() after qcom_q6v5_prepare()
>   and unwind any partial or failed startup back to HLOS.
> - Reclaim MSS_MSA -> HLOS in qcom_pas_stop() on successful shutdown
>   and preserve shutdown errors across qcom_smem_bust_hwspin_lock_by_host(=
).
> - Track SCM-updated owner masks in qcom_pas_reclaim_memory() so any
>   failed reclaim remains visible and is retried on the next start.
>
> Tested on Xiaomi MIX Flip (SM8650): 5 consecutive MPSS stop/start SSR
> cycles with QMI and IPA recovery passed with no SoC resets, and
> error-path behavior was exercised with host lifecycle simulations.
>
> Note: Codex was used to assist with drafting the patch and commit
> message based on SM8650 Xiaomi MIX Flip SSR testing; the changes were
> reviewed and verified by the author.
>
> Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>

[Severity: Low]
This looks like a bug fix for SM8650 MPSS restarts.  Should it include:

  Fixes: a3dd84d308c5 ("remoteproc: qcom: pas: Add SM8650 remoteproc suppor=
t")

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index 57a111a0d75e9..e40e773700a66 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c

[ ... ]

> @@ -305,6 +308,88 @@ static int qcom_pas_map_carveout(struct rproc *rproc=
, phys_addr_t mem_phys, size

[ ... ]

> +static int qcom_pas_assign_memory_region(struct qcom_pas *pas)
> +{
> +	struct qcom_scm_vmperm perm[2];
> +	unsigned int count =3D 0;
> +	int offset;
> +	int ret;
> +
> +	if (!pas->region_assign_idx)
> +		return 0;
> +
> +	if (pas->region_assigned) {
> +		ret =3D qcom_pas_reclaim_memory(pas);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can this reclaim the MPSS regions while the modem is still running after a
failed shutdown?

In qcom_pas_stop(), a failed qcom_pas_shutdown() intentionally skips
qcom_pas_unassign_memory_region(), leaving pas->region_assigned set.  If
that happens during rproc_start() rollback after rproc_start_subdevices()
fails, rproc_start() ignores the stop() error and leaves rproc->state
offline.

A later rproc_boot() then re-enters qcom_pas_assign_memory_region() and
calls qcom_pas_reclaim_memory(), transferring the regions back to HLOS
even though the previous shutdown failed, which can trigger an XPU fault
or SoC reset.

[ ... ]

> @@ -407,6 +498,9 @@ static int qcom_pas_start(struct rproc *rproc)
>  	clk_disable_unprepare(pas->xo);
>  disable_proxy_pds:
>  	qcom_pas_pds_disable(pas, pas->proxy_pds, pas->proxy_pd_count);
> +unassign_mem:
> +	if (pas->region_assign_on_ssr)
> +		qcom_pas_unassign_memory_region(pas);
>  disable_irqs:
>  	qcom_q6v5_unprepare(&pas->q6v5);

[Severity: Medium]
Can this reclaim the MPSS regions before the modem has actually shut down
on a start timeout?

SM8650 sets both decrypt_shutdown and dtb_pas_id.  In qcom_pas_stop(),
reclaim is gated on a full shutdown that polls
qcom_pas_shutdown_poll_decrypt() and shuts down pas->dtb_pas_id.  On
timeout in qcom_pas_start(), however, the unwind ignores the return value
of qcom_pas_shutdown(), skips decrypt polling and dtb shutdown, and still
falls through to unassign_mem:

drivers/remoteproc/qcom_q6v5_pas.c:qcom_pas_start() {
    ...
	ret =3D qcom_q6v5_wait_for_start(&pas->q6v5, msecs_to_jiffies(5000));
	if (ret =3D=3D -ETIMEDOUT) {
		dev_err(pas->dev, "start timed out\n");
		qcom_pas_shutdown(pas->pas_id);
		goto unmap_carveout;
	}
    ...
}

Reclaiming the regions while PAS shutdown is still in progress or has
failed can trigger an XPU fault or SoC reset.

[ ... ]

> @@ -964,6 +1020,12 @@ static int qcom_pas_probe(struct platform_device *p=
dev)
>  	pas->region_assign_count =3D min_t(int, MAX_ASSIGN_COUNT, desc->region_=
assign_count);
>  	pas->region_assign_vmid =3D desc->region_assign_vmid;
>  	pas->region_assign_shared =3D desc->region_assign_shared;
> +
> +	/* SDX75 and Hawi also list SM8650 as a fallback compatible. */
> +	pas->region_assign_on_ssr =3D desc->region_assign_on_ssr &&
> +		of_property_match_string(pdev->dev.of_node, "compatible",
> +					 "qcom,sm8650-mpss-pas") =3D=3D 0;
> +

[Severity: Low]
Does hardcoding "qcom,sm8650-mpss-pas" here silently disable
desc->region_assign_on_ssr for any other descriptor that sets it?

Checking index 0 of compatible breaks standard DT match-table dispatch, and
the binding in Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas=
.yaml
also lists qcom,maili-mpss-pas as a fallback alongside SDX75 and Hawi.
Giving the fallback compatibles explicit qcom_pas_of_match[] entries with
a non-SSR descriptor (as qcom,sdx75-mpss-pas already has) would let
qcom_pas_probe() copy desc->region_assign_on_ssr directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-sm8650-pas=
-dsm-ssr-v1-1-9a099f301130@foxmail.com?part=3D1
