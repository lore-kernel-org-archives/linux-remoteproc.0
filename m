Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798567448;
	b=LAsUABzqKPXjDURAOlVl7VQklB5Ik6038uDzKotFqRkezDPp3plcbjthGLxbZHUTSKpE
	 ltF0z8E0uc1spnYZmplZ/qeAXchB42KG/pvxbcE/aZOr5KZvAPd7NNHYvLzSLBBzvuTWf
	 +wisC7mh9OQZhp03L5lXawX7YP74vn0hcRoxSlEqoVn9Q0SkniX5tkIYoPK6PLagWkwfA
	 aYFP5cdPdv2XD1rblo0dtzLmzp+8ciwu0xPkj5gZVNLzF76TRo6V0UOiz+Y5B1InehEE+
	 axHfQlSNFBs3Kk+C7g8RA8nU58QLEbIsNVp/u7E/xgFPAJZPu0fvNKxkZyaEmtLHjHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567448;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BaEPNoqKvzn0OcCFGHan652fv2jHygXDGBh1VRGc3TI=;
	b=Ja2Fto5Xkh7AsuP2bIAx89xfeDD8nwkOhQfeA7oteofNPWoKbx3RZziw+29buJfWxx91
	 DZqDPkLQ0stH8UnIAEvyPM/7blmlCDP+86ACT3XAKOp7lCBtx+GwLbIhO/sL5pxLorgja
	 1FpALwdMfKL5BspLcfqnIY29JPDBsOlLCp6/PuLZEUHgGYquE+desX5IM/UR2oxfKVV3N
	 7xC9jk6oxH5ygU9D/nD5hqtJD8/wAKD6Vh42oD5YB25X98Lk7XGzJI+y4/7G+D33fnHLm
	 j50BhBSPgk2IHx+cw6i7e4+Qp3B6/oZKuDJPTZxE9V1lZHvQ0ENUzWBqfEntqyfBYTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpX5TudM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52341606A68C;
	Tue, 29 Dec 2026 18:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpX5TudM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798567448;
	b=MD+qfnLu4ftzQ4VytN9JgJffiarAP3GrEBdHp0aYyZvTLtFthu0n2+UfdSC6JyUreOCl
	 clpUAhVle1nubcZUccRuq44Qh4dSfzPOA9YBZQedEC5rTWofsL4X80mUc/cK+YJ7+7O+Q
	 osvQq1VUQGC1G/AS55+ILXSgblNQfCVvuL9HmnuKOvUaBXbeHjkYhp70hcl/7xIPGoDBG
	 YTttyHTBuOD0rFFK1NGmTad8KE/QkhFKKx3kqa54DcI82waxf3caEHph6d4g2vXp5vgRq
	 eGb9hiz+CP9NvGS95v18e5tzwP42b31o0TLOs32tudMfhTIrvppgRuLi/YEXuq3pi0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798567448;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BaEPNoqKvzn0OcCFGHan652fv2jHygXDGBh1VRGc3TI=;
	b=iUxFWTPM5+ZJiIBSkAgQpDdfnMm7IBEwgRsLy/A2HYyQAxYO/nYpglvy6HANuBOA3EhR
	 O8INV+nW3IJ2RSF1Luqcs2LgG/R1xDqe2siQ8l7TbKKNmKkHSffBjW276hySPP5AnppcN
	 tDaUXmfEzQeifd7ZIE1uKVjUIAoZ1WweRKDTnruMOdQWRt/DBQhQIopEePaM5Mxvtem5r
	 PWQnqVElqpnWbLa06kfRI+pWcNG3UEKvZf5uOUQieKjIziIIdf/W03Edew2grK3yiM54j
	 95pqstIxq+dYWeEl+ya5oNd8CcaqwB29bZWa8q6/TTAsaJqmNjSQfB9Y6gKrjqdtpAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 619C01F000DB;
	Tue, 29 Dec 2026 18:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567447;
	bh=BaEPNoqKvzn0OcCFGHan652fv2jHygXDGBh1VRGc3TI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YpX5TudMLEcj3iwBNb3MMDWqtKc4/v8WDbgndhWNmppud9ETA1l/bs01xipqj/n+c
	 x3BPHT4jXY7yry7WIybuVj4PLYo3ntyEXGBe2c7n+cwu0YqKDa7mspvyny76m7gUjc
	 aHPBNwQ3xHw/tX1lGTVa5lYSvLGykeTgUkRSaMqB8KYDQGK5l/JG2Nbv3K2J/2fGyG
	 oFA+f4Q7ijqqejEgWgQNCZs4ybBzDA0VMyyszrjHTd3/S+R+K9uQLGb3gF99hJ/QCE
	 MsP8EbmWZUqNRgU0WX1hFy7/zkN0Lr+cFesFZlUuUGjKUL5Fd2889KscQ9O3vUrj+y
	 vPgnW9sC5zTIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E482958844;
	Tue, 29 Dec 2026 18:04:06 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 12:04:07 -0600
Subject: [PATCH RFC 2/2] remoteproc: qcom: pas: Hand the extra memory over
 at each start
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-pas-memory-each-start-v1-2-80d492c08c83@gmail.com>
References: <20261229-pas-memory-each-start-v1-0-80d492c08c83@gmail.com>
In-Reply-To: <20261229-pas-memory-each-start-v1-0-80d492c08c83@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798567445; l=4544;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=y8rDH0eCLoA/ohrs6oHNWlOeU2jdh/XYdteC0WthdKw=;
 b=O8jHYxi0LS7sXZWDtwdKq7MJtAODPlO3iw++j9obrV6f4fCG0va3nXVi+Ec7xj5PJapUQgpL7
 XuMkTzrPJBTCifhG5mSMUaBnftDtYtynEUfkXVcOakVvCUNmu0+v0Jo
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

Some modems need extra memory regions that are assigned to their VMID.
They are assigned once, when the driver probes, and come back to Linux
only when it is removed. A stop and a start in between leave them with
the modem.

On an SDX72 (the SDX75 family, three regions) the second start of the
modem in one boot reset the whole system. The secure world had accepted
and released the modem, and the reset came while the driver waited for
its ready interrupt. The vendor driver takes the regions back after each
shutdown and assigns them again first thing at each start, and restarts
the modem on the same device.

Do the same: take regions that are not shared with Linux back at a stop,
if both the modem and its device tree image are shut down, and assign
them in qcom_pas_start(). The assignment in probe stays, so the first
start is as before. If a region does not come back, let the stop fail:
the modem must then not be started again.

Recovery from a crash uses the same stop and start.

Shared regions, as those of the CDSP, stay assigned all the time.

Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 42 +++++++++++++++++++++++++++++++++++---
 1 file changed, 39 insertions(+), 3 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 4196b93d4..628e70b73 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -318,6 +318,11 @@ static int qcom_pas_assign_memory_region(struct qcom_pas *pas)
 	for (offset = 0; offset < pas->region_assign_count; ++offset) {
 		struct resource res;
 
+		/* Nothing to do for a region that was handed over before */
+		if (pas->region_assign_owners[offset] &&
+		    !(pas->region_assign_owners[offset] & BIT(QCOM_SCM_VMID_HLOS)))
+			continue;
+
 		ret = of_reserved_mem_region_to_resource(pas->dev->of_node,
 							 pas->region_assign_idx + offset,
 							 &res);
@@ -356,16 +361,22 @@ static int qcom_pas_assign_memory_region(struct qcom_pas *pas)
 	return 0;
 }
 
-static void qcom_pas_unassign_memory_region(struct qcom_pas *pas)
+static int qcom_pas_unassign_memory_region(struct qcom_pas *pas)
 {
 	struct qcom_scm_vmperm perm;
+	int err = 0;
 	int offset;
 	int ret;
 
 	if (!pas->region_assign_idx || pas->region_assign_shared)
-		return;
+		return 0;
 
 	for (offset = 0; offset < pas->region_assign_count; ++offset) {
+		/* Skip a region that was never handed over, or is back already */
+		if (!pas->region_assign_owners[offset] ||
+		    pas->region_assign_owners[offset] & BIT(QCOM_SCM_VMID_HLOS))
+			continue;
+
 		perm.vmid = QCOM_SCM_VMID_HLOS;
 		perm.perm = QCOM_SCM_PERM_RW;
 
@@ -373,9 +384,13 @@ static void qcom_pas_unassign_memory_region(struct qcom_pas *pas)
 					  pas->region_assign_size[offset],
 					  &pas->region_assign_owners[offset],
 					  &perm, 1);
-		if (ret < 0)
+		if (ret < 0) {
 			dev_err(pas->dev, "unassign memory %d failed\n", offset);
+			err = ret;
+		}
 	}
+
+	return err;
 }
 
 static int qcom_pas_start(struct rproc *rproc)
@@ -387,6 +402,13 @@ static int qcom_pas_start(struct rproc *rproc)
 	if (ret)
 		return ret;
 
+	/* Shared regions stay assigned from probe to remove */
+	if (!pas->region_assign_shared) {
+		ret = qcom_pas_assign_memory_region(pas);
+		if (ret)
+			goto disable_irqs;
+	}
+
 	ret = qcom_pas_pds_enable(pas, pas->proxy_pds, pas->proxy_pd_count);
 	if (ret < 0)
 		goto disable_irqs;
@@ -505,8 +527,10 @@ static void qcom_pas_handover(struct qcom_q6v5 *q6v5)
 static int qcom_pas_stop(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
+	bool stopped;
 	int handover;
 	int dtb_ret;
+	int err;
 	int ret;
 
 	ret = qcom_q6v5_request_stop(&pas->q6v5, pas->sysmon);
@@ -533,6 +557,8 @@ static int qcom_pas_stop(struct rproc *rproc)
 
 	qcom_pas_unmap_carveout(rproc, pas->mem_phys, pas->mem_size);
 
+	stopped = !ret;
+
 	handover = qcom_q6v5_unprepare(&pas->q6v5);
 	if (handover)
 		qcom_pas_handover(&pas->q6v5);
@@ -540,6 +566,16 @@ static int qcom_pas_stop(struct rproc *rproc)
 	if (pas->smem_host_id)
 		ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
 
+	/*
+	 * Take the memory back only from a remote processor that is off. It is
+	 * handed over again at the next start.
+	 */
+	if (stopped) {
+		err = qcom_pas_unassign_memory_region(pas);
+		if (err)
+			ret = err;
+	}
+
 	return ret;
 }
 

-- 
2.43.0


