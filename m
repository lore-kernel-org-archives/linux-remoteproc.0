Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568213;
	b=ENoOPVzigqwYwsjc4MKUNXWELkgNtZWKppG2pX45/PiPOMQeWl7Br9RaGrCSD3WQZpA+
	 Fv8UHieacue0djEpTcByFQq6T7XI5FbF7e03Bnp/mxH7RVHWX4Xk/cxFFbga+GEsWeH2B
	 4sHZ22553X1SjdiF3IHazs1fWX9nfhkB6RD9Zjf2J2M3MLrrvHZmV2d6CzoSA5DU/9CMh
	 ONcdHpl2N2KGTyPX0mAU0YsXW9i64JHABFsvw2gKg/iGNt74dgpU9MTPI2dB9rxUeXa8g
	 laY8NhCyEI2DX/vH1AyO3YX9FXUG47Z5qg7CopnSxBHN3Yqwap+gBrv9iOKzWqnOl5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q67N36/xdXXtzHVPj84OLDCIQocCcx8yOEPlwEO95V8=;
	b=FeRw0BNVBwvZ1j21cfkWgAfYTqNlh3VD0jAJNkO7J/+KjK4MDlwjsQg8ibcm25PI+d1m
	 w0ZwBXly8p2CIb/64BRZoeREAdRofO/ZFKTQSx/W03Q9/Zj10eLGZpfWvzA6iOqYCQv1M
	 pjZnqWpzYKADnxPWfMOx8fBFAUv9vtppzw04myw54ldDx6Hh8COZ9EWGE6AbZsROuafhG
	 viHqPUV73mdmtBGIiZQ7NPD1TQMps6BvkWPmkFV4dfaP8qExZlvfoLU8y0vyKsPPygPRB
	 1YzPoTS7s2tOKfp3D1DCajA3hx+2Y9PXafADFIkl1Ky4YLmf46Ou0E42ye3j52y4trg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naqa19hU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD23606A31F;
	Tue, 29 Dec 2026 18:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naqa19hU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71D0E1F000DA;
	Tue, 29 Dec 2026 18:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568212;
	bh=q67N36/xdXXtzHVPj84OLDCIQocCcx8yOEPlwEO95V8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=naqa19hUt+P7MRmSkHL8EODRFsF0+aNiUfPGzAc0gfrKzuFLUUCR706NAsOWpz25y
	 15wp3CPHWIqO6p6i7dfkrAOLZ1LQNeRa70NKahDSG6xcPwQz5pL0eQXDdBHAuWE0JR
	 AOMlGT8VgrcDCWXcTUXsA8HdZChzvDRsyLlMccOi6rSsSdpWHRx93dUM3piCDmCKHs
	 AnDBcdng6dg4pcXJCD0n49TEavzqEZEYxgizoyYUu12pXAHbz4HNVfGhj+vF0rMNHk
	 j28TpxhnJxlfZltOVkdPM8NzsrzEn7Zg+oWK0vMzS+cm7T/INjDbahEhbEOlPaPWkP
	 /uNdJbsF7Zkuw==
Message-ID: <sashiko-outbox-291938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/2] remoteproc: qcom: pas: Hand the extra memory
 over at each start
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Griffin" <christophergriffin05@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
In-Reply-To: <20261229-pas-memory-each-start-v1-2-80d492c08c83@gmail.com>
References: <20261229-pas-memory-each-start-v1-0-80d492c08c83@gmail.com>
 <20261229-pas-memory-each-start-v1-2-80d492c08c83@gmail.com>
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
Date: Tue, 29 Dec 2026 18:16:52 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] remoteproc: qcom: pas: qcom_pas_stop() masks shutdown error and
  skips unassign
- [Medium] remoteproc: qcom: pas: qcom_pas_stop() unassign error causes
  double teardown
- [Medium] remoteproc: qcom: pas: unlocked unassign in qcom_pas_remove()
  races start/stop
- [Medium] remoteproc: qcom: pas: qcom_pas_start() misses memory
  unassign on error/timeout
- [Low] remoteproc: qcom: pas: missing Fixes trailer for commit
  c63c0a7cab91
--

commit 66ea22a96d6dc1aff7981023bc1fb290f39b8ed0
Author: Christopher Griffin <christophergriffin05@gmail.com>

> remoteproc: qcom: pas: Hand the extra memory over at each start
>
> Some modems need extra memory regions that are assigned to their VMID.
> They are assigned once, when the driver probes, and come back to Linux
> only when it is removed. A stop and a start in between leave them with
> the modem.
>
> On an SDX72 (the SDX75 family, three regions) the second start of the
> modem in one boot reset the whole system. The secure world had accepted
> and released the modem, and the reset came while the driver waited for
> its ready interrupt. The vendor driver takes the regions back after each
> shutdown and assigns them again first thing at each start, and restarts
> the modem on the same device.
>
> Do the same: take regions that are not shared with Linux back at a stop,
> if both the modem and its device tree image are shut down, and assign
> them in qcom_pas_start(). The assignment in probe stays, so the first
> start is as before. If a region does not come back, let the stop fail:
> the modem must then not be started again.
>
> Recovery from a crash uses the same stop and start.
>
> Shared regions, as those of the CDSP, stay assigned all the time.
>
> Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>

[Severity: Low]
This fixes a system reset on modem restart caused by the probe-only memory
assignment lifecycle.  Should this include:

  Fixes: c63c0a7cab91 ("remoteproc: qcom_q6v5_pas: add support for assignin=
g memory to firmware")

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index 4196b93d4f7a8..628e70b737771 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c

[ ... ]

> @@ -387,6 +402,13 @@ static int qcom_pas_start(struct rproc *rproc)
>  	if (ret)
>  		return ret;
> =20
> +	/* Shared regions stay assigned from probe to remove */
> +	if (!pas->region_assign_shared) {
> +		ret =3D qcom_pas_assign_memory_region(pas);
> +		if (ret)
> +			goto disable_irqs;
> +	}
> +
>  	ret =3D qcom_pas_pds_enable(pas, pas->proxy_pds, pas->proxy_pd_count);
>  	if (ret < 0)
>  		goto disable_irqs;

[Severity: Medium]
Does qcom_pas_start() need to reclaim the extra memory regions on its error
paths?

When qcom_q6v5_wait_for_start() times out, qcom_pas_start() shuts the modem
down via qcom_pas_shutdown() and unwinds without calling
qcom_pas_unassign_memory_region().  Because rproc_start() does not invoke
ops->stop() when start fails, the next start skips every region in
qcom_pas_assign_memory_region() and boots the modem after a shutdown with
stale VMID ownership, reproducing the system reset.

Earlier failures in qcom_pas_start(), including a partial failure in
qcom_pas_assign_memory_region(), likewise leave regions assigned to the
modem while rproc->state stays RPROC_OFFLINE.  Unwinding with
qcom_pas_unassign_memory_region() (after confirming both PAS and DTB
shutdown succeeded on the timeout path) would keep ownership consistent.

[ ... ]

> @@ -533,6 +557,8 @@ static int qcom_pas_stop(struct rproc *rproc)
> =20
>  	qcom_pas_unmap_carveout(rproc, pas->mem_phys, pas->mem_size);
> =20
> +	stopped =3D !ret;
> +
>  	handover =3D qcom_q6v5_unprepare(&pas->q6v5);
>  	if (handover)
>  		qcom_pas_handover(&pas->q6v5);
> @@ -540,6 +566,16 @@ static int qcom_pas_stop(struct rproc *rproc)
>  	if (pas->smem_host_id)
>  		ret =3D qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
> =20
> +	/*
> +	 * Take the memory back only from a remote processor that is off. It is
> +	 * handed over again at the next start.
> +	 */
> +	if (stopped) {
> +		err =3D qcom_pas_unassign_memory_region(pas);
> +		if (err)
> +			ret =3D err;
> +	}
> +
>  	return ret;
>  }

[Severity: High]
Can qcom_pas_stop() mask a shutdown failure and return 0 while skipping
memory unassignment?

All three non-shared MPSS descriptors (sm8550_mpss_resource,
sm8650_mpss_resource, and sm8750_mpss_resource) set smem_host_id =3D 1.  Wh=
en
qcom_pas_shutdown() fails, stopped is false,
qcom_smem_bust_hwspin_lock_by_host() overwrites ret with 0, and
qcom_pas_unassign_memory_region() is skipped.

rproc_stop() then marks rproc->state as RPROC_OFFLINE, so
rproc_boot_recovery() proceeds to coredump and rproc_start() against a
modem that never stopped and still owns the extra regions.  Preserving the
shutdown error in ret across qcom_smem_bust_hwspin_lock_by_host() avoids
returning success when the regions were not reclaimed.

[Severity: Medium]
Can returning an error from qcom_pas_unassign_memory_region() here cause
double teardown and resource leaks?

By this point qcom_pas_stop() has already unmapped the carveouts and run
qcom_q6v5_unprepare() and qcom_pas_handover().  When ops->stop() fails,
__rproc_shutdown() restores rproc->power and leaves rproc->state running or
crashed.

A subsequent stop retry or driver removal then re-enters qcom_pas_stop(),
repeating iommu_unmap() and calling qcom_pas_handover() a second time
(qcom_q6v5_unprepare() never sets handover_issued), causing unbalanced
regulator, clock, and power domain disables.

During rproc_del(), the early return from __rproc_shutdown() also skips
rproc_resource_cleanup(), rproc_disable_iommu(), and
kfree(rproc->cached_table); since rproc_del() ignores the error and
rproc_type_release() does not free them, those resources are leaked.

[Severity: Medium]
Can qcom_pas_remove() race with qcom_pas_start() or qcom_pas_stop() on
pas->region_assign_owners[]?

qcom_pas_start() and qcom_pas_stop() now update the region_assign arrays
under rproc->lock, while qcom_pas_remove() calls
qcom_pas_unassign_memory_region() without holding rproc->lock.  Because
rproc_del() ignores errors from __rproc_shutdown() and cdev_del() does not
drain open /dev/remoteprocX file descriptors:

CPU0                                  CPU1
qcom_pas_remove()
  rproc_del()
    __rproc_shutdown() -> error
    cdev_del()
                                      rproc_cdev_write("stop")
                                        mutex_lock(&rproc->lock)
                                        qcom_pas_stop()
  qcom_pas_unassign_memory_region()
    qcom_scm_assign_mem()               qcom_pas_unassign_memory_region()
                                          qcom_scm_assign_mem()
                                            <-- data race

Both contexts then issue concurrent qcom_scm_assign_mem() calls for the
same region and corrupt pas->region_assign_owners[].  The same race can
happen if __rproc_shutdown() returns -EINTR on mutex_lock_interruptible().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-pas-memory=
-each-start-v1-0-80d492c08c83@gmail.com?part=3D2
