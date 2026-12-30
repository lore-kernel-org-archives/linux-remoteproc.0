Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798608646;
	b=iEIAELws03CKgufA97fs/aS+xfgYOjA4U6mEn0YzRzjxWqjUkTKv50ad/ADtnc8L9rKk
	 nTIFTnkV5YO64gvSbnlItiBW4Gby9veQp4mdc2cmdRpc0scmE5H3dNCV2dPq0z/jYGJc9
	 A3lkds9XO1IzFI1SQxjgvR7grKjcRkjPxySwXotxrq/cVaXA0CvS4XY74Qx3zWNTZIW/o
	 mf5S7j67/0QBusjTApCS+DlkLCS6sigsG8CYSznwDUYLz4ELR5IU+iX7qxSx24B+ReRM/
	 wQO3xuI75Vxeca3IX/r2H4FXVvbHlh6vqsWCGAoFBe/up4rkcerKB2+qkKqGjsFW/Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608646;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=20ZhNs8syK8WQJQDp8UD1D3XA1PP9dkzwaqbhg6taW8=;
	b=CdHQY3eGsA1jLocB/EEnqvimVeutGYVILo0wLs3UMIHUx+r/d37uEXyUdwHhGv0O15t+
	 UYmhTJBW5TmT77TSVx2Nd+rdHbzLuu4qyD+16VRtmhdpe8wT5M8F68IjRvL7iRiMXa8jD
	 9OmONBEwz5GxvGOMpUD2w0rsC7DKUyyHSTYNjhISOenmjSIb+LAqKGy773wj1lPttM5mU
	 YQfW1TYD1u/JW9MaI7sG8/drafPyVI/iaXP5GQeov94VJIbZQzsV6d/dvfDhd+VevgVTV
	 3shAralWxySXRoOBRepUkwckuKpMyD3ZSN4oAyX/KgUWL+MAYVwytaPFpyvh88zPW5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQMj++gN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35671606A31F;
	Wed, 30 Dec 2026 05:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQMj++gN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798608645;
	b=O77qCRsDeDiP0mY48+/gWXKZIVGInuxWPoTBhzvKAaAZULmKv7u/qvllUMdCyOsHx+vF
	 9uL23iiB/Nd1OURnEAQCmsMtckhFyn5WbIeCD/bvFrGcP7hXyzVRM/zTiKxSaDVeNInak
	 osolMfNNk4i1D9jgxFH5PGgtwMOwzbMr/34lnr7qy7/bdM9I3EMFL6mTS4mL7Mc24Pt98
	 8WwB0CXlfESrGrJgWZb4DKsDMEvl/pNV0igO/Cg3ayqKfxKanj1p03Z+I4w1vLklfT/xj
	 atuOWAupNziH6DIH8B55u1ePku1/BZChuteyA9a/U+08T0SsEGHtOUNpO55kkxNIKnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798608645;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=20ZhNs8syK8WQJQDp8UD1D3XA1PP9dkzwaqbhg6taW8=;
	b=uIdJFjvbtrOCeKpzgKTJqWogKY65CNXDXnZKe5kbekyB7Cr6Z+vB/+jMfmP3urPoaj0f
	 SnefaQ6tmWKyVWx4HmG9M4AzWmNozG9MlqdcO3qaBj4Zt/i8Bfvlp5fAtZ93V+48d2S3+
	 TYMedMD5HBOeqydqvFuw8svT3w3mnoUW86Nvgo1bNfILBOVLaUvtLwsCcED13Ti6mVyHe
	 eIhtkG2uRKHKDXp/Ju734CyORg19Mb+UpPV3IBSvkuokHlzLM+qvx1TPLw839GzKU1geT
	 TXZ2wGsFOLvFDVVzG8s+QI/oUdWIO8dle0WcA6+t8LLbtbBFII2DcHEtut1j6OsBkIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0587F1F000D9;
	Wed, 30 Dec 2026 05:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798608645;
	bh=20ZhNs8syK8WQJQDp8UD1D3XA1PP9dkzwaqbhg6taW8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iQMj++gNuYLOWWthdnFd/1/uBcTp2ukv3bC9ek41Ui0gXWo6yROf3x8ahhhdqZv/a
	 tkaIormg/yq/XNDe0qjOgf2QkGUSJGQFn/PNqsqEH1wLrY/b24D/BFX1StE4Iq2v21
	 jUfhZMLUN4gtS1fbie8CE4v7rxRU4H5JQcLfKzUPjCEjDp8J5MZqicsThhOwK45l7X
	 Tsso7bi7eL6j2rqP3lLc25/mlHjmghMGwr+ILRKJJ23DKpYT30QP6b1CQeD4ux35NK
	 QMdmLuVHw7QkZpIdYO9pIWGPpI8eZyJQwd3xJFYJkvXNABNAdDWGRA1LJpQ038Pi5s
	 IAYLOFzfaesXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 759AF589E7;
	Wed, 30 Dec 2026 05:30:44 +0000 (UTC)
From: Sirius Crimson via B4 Relay <devnull+crimson1984.foxmail.com@kernel.org>
Date: Wed, 30 Dec 2026 13:30:40 +0800
Subject: [PATCH] remoteproc: qcom: pas: reassign SM8650 MPSS memory on
 restart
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
Message-Id: <20261230-sm8650-pas-dsm-ssr-v1-1-9a099f301130@foxmail.com>
X-B4-Tracking: v=1; b=H4sIAP+WNGsC/x3MMQqAMAxA0atIZgNpxVq9ijiUGjWDWhoQQby7x
 fEN/z+gnIUVhuqBzJeonEeBqSuIWzhWRpmLwZJ1xjaEunvXEqagOOuOqhk9hY5c7HwfLZQwZV7
 k/qfj9L4fBkuqFWQAAAA=
X-Change-ID: 20261230-sm8650-pas-dsm-ssr-80a706c789c2
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sirius Crimson <crimson1984@foxmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798608642; l=9773;
 i=crimson1984@foxmail.com; s=20261230; h=from:subject:message-id;
 bh=hU1x6IFjD7maqd21tSmbjPmuFOtbBfFp4Tnh4WbYsVg=;
 b=0U9kCsRAu7jbqExrNo1T2TprpTLedyJkrt4Gmy3yU2TMLX98e989YG/fbgf5rIqG3KSobglnt
 8BTce1jLV4PDCqAhDMFixXkOIh6psZUQcMwGuPcn60SJ7xGw0xLnAWk
X-Developer-Key: i=crimson1984@foxmail.com; a=ed25519;
 pk=Vh5nVWrfRy/LcI5rN1cHSVP6EOgYk0snlrCyp5JKRIo=
X-Endpoint-Received: by B4 Relay for crimson1984@foxmail.com/20261230 with
 auth_id=2052
X-Original-From: Sirius Crimson <crimson1984@foxmail.com>
Reply-To: crimson1984@foxmail.com
Content-Transfer-Encoding: 7bit

From: Sirius Crimson <crimson1984@foxmail.com>

On Qualcomm SM8650 (tested on Xiaomi MIX Flip), leaving the two MPSS
DSM regions (mpss_dsm_mem, mpss_dsm_mem_2) and qlink_logging_mem
assigned to QCOM_SCM_VMID_MSS_MSA across a modem shutdown causes the
SoC to reset shortly after the next modem boot, before the QMI
handshake begins.

Stock SM8650 firmware expects these regions to be reclaimed back to
QCOM_SCM_VMID_HLOS when the modem stops and reassigned to
QCOM_SCM_VMID_MSS_MSA before the modem is authenticated and started
again.

Split reserved-memory resolution from SCM ownership transfer and tie
SM8650 MPSS region assignment to the remoteproc start/stop lifecycle:

- Resolve the shared/assigned reserved-memory regions once at probe in
  qcom_pas_init_assign_memory_region().
- Add region_assign_on_ssr to struct qcom_pas_data/struct qcom_pas and
  enable it only for sm8650_mpss_resource when the primary compatible
  is "qcom,sm8650-mpss-pas", so fallback compatibles (SDX75, Hawi)
  keep probe-lifetime assignment.
- Assign HLOS -> MSS_MSA in qcom_pas_start() after qcom_q6v5_prepare()
  and unwind any partial or failed startup back to HLOS.
- Reclaim MSS_MSA -> HLOS in qcom_pas_stop() on successful shutdown
  and preserve shutdown errors across qcom_smem_bust_hwspin_lock_by_host().
- Track SCM-updated owner masks in qcom_pas_reclaim_memory() so any
  failed reclaim remains visible and is retried on the next start.

Tested on Xiaomi MIX Flip (SM8650): 5 consecutive MPSS stop/start SSR
cycles with QMI and IPA recovery passed with no SoC resets, and
error-path behavior was exercised with host lifecycle simulations.

Note: Codex was used to assist with drafting the patch and commit
message based on SM8650 Xiaomi MIX Flip SSR testing; the changes were
reviewed and verified by the author.

Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 169 ++++++++++++++++++++++++++-----------
 1 file changed, 119 insertions(+), 50 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 57a111a0d75e9de24a8d9947b78114df60e00c77..e40e773700a666a2dbdd605d9cac80f6c974b80e 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -81,6 +81,7 @@ struct qcom_pas_data {
 	int region_assign_idx;
 	int region_assign_count;
 	bool region_assign_shared;
+	bool region_assign_on_ssr;
 	int region_assign_vmid;
 	bool early_boot;
 	bool needs_tzmem;
@@ -132,6 +133,8 @@ struct qcom_pas {
 	int region_assign_idx;
 	int region_assign_count;
 	bool region_assign_shared;
+	bool region_assign_on_ssr;
+	bool region_assigned;
 	int region_assign_vmid;
 	u64 region_assign_owners[MAX_ASSIGN_COUNT];
 
@@ -305,6 +308,88 @@ static int qcom_pas_map_carveout(struct rproc *rproc, phys_addr_t mem_phys, size
 	return ret;
 }
 
+/*
+ * SCM updates each owner mask only on success. Keep failed transfers
+ * visible so that a later start can retry reclaiming those regions.
+ */
+static int qcom_pas_reclaim_memory(struct qcom_pas *pas)
+{
+	struct qcom_scm_vmperm perm = {
+		.vmid = QCOM_SCM_VMID_HLOS,
+		.perm = QCOM_SCM_PERM_RW,
+	};
+	int err = 0;
+	int offset;
+	int ret;
+
+	for (offset = pas->region_assign_count - 1; offset >= 0; offset--) {
+		if (pas->region_assign_owners[offset] == BIT(QCOM_SCM_VMID_HLOS))
+			continue;
+
+		ret = qcom_scm_assign_mem(pas->region_assign_phys[offset],
+					  pas->region_assign_size[offset],
+					  &pas->region_assign_owners[offset],
+					  &perm, 1);
+		if (ret) {
+			dev_err(pas->dev, "failed to reclaim region %d: %d\n",
+				offset, ret);
+			err = ret;
+		}
+	}
+
+	pas->region_assigned = !!err;
+
+	return err;
+}
+
+static void qcom_pas_unassign_memory_region(struct qcom_pas *pas)
+{
+	if (!pas->region_assigned || !pas->region_assign_idx || pas->region_assign_shared)
+		return;
+
+	qcom_pas_reclaim_memory(pas);
+}
+
+static int qcom_pas_assign_memory_region(struct qcom_pas *pas)
+{
+	struct qcom_scm_vmperm perm[2];
+	unsigned int count = 0;
+	int offset;
+	int ret;
+
+	if (!pas->region_assign_idx)
+		return 0;
+
+	if (pas->region_assigned) {
+		ret = qcom_pas_reclaim_memory(pas);
+		if (ret)
+			return ret;
+	}
+
+	if (pas->region_assign_shared) {
+		perm[count].vmid = QCOM_SCM_VMID_HLOS;
+		perm[count++].perm = QCOM_SCM_PERM_RW;
+	}
+	perm[count].vmid = pas->region_assign_vmid;
+	perm[count++].perm = QCOM_SCM_PERM_RW;
+
+	for (offset = 0; offset < pas->region_assign_count; offset++) {
+		ret = qcom_scm_assign_mem(pas->region_assign_phys[offset],
+					  pas->region_assign_size[offset],
+					  &pas->region_assign_owners[offset],
+					  perm, count);
+		if (ret) {
+			dev_err(pas->dev, "failed to assign region %d: %d\n",
+				offset, ret);
+			qcom_pas_reclaim_memory(pas);
+			return ret;
+		}
+	}
+	pas->region_assigned = true;
+
+	return 0;
+}
+
 static int qcom_pas_start(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
@@ -314,9 +399,15 @@ static int qcom_pas_start(struct rproc *rproc)
 	if (ret)
 		return ret;
 
+	if (pas->region_assign_on_ssr) {
+		ret = qcom_pas_assign_memory_region(pas);
+		if (ret)
+			goto disable_irqs;
+	}
+
 	ret = qcom_pas_pds_enable(pas, pas->proxy_pds, pas->proxy_pd_count);
 	if (ret < 0)
-		goto disable_irqs;
+		goto unassign_mem;
 
 	ret = clk_prepare_enable(pas->xo);
 	if (ret)
@@ -407,6 +498,9 @@ static int qcom_pas_start(struct rproc *rproc)
 	clk_disable_unprepare(pas->xo);
 disable_proxy_pds:
 	qcom_pas_pds_disable(pas, pas->proxy_pds, pas->proxy_pd_count);
+unassign_mem:
+	if (pas->region_assign_on_ssr)
+		qcom_pas_unassign_memory_region(pas);
 disable_irqs:
 	qcom_q6v5_unprepare(&pas->q6v5);
 
@@ -464,8 +558,15 @@ static int qcom_pas_stop(struct rproc *rproc)
 	if (handover)
 		qcom_pas_handover(&pas->q6v5);
 
-	if (pas->smem_host_id)
-		ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
+	if (pas->region_assign_on_ssr && !ret)
+		qcom_pas_unassign_memory_region(pas);
+
+	if (pas->smem_host_id) {
+		int err = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
+
+		if (!ret)
+			ret = err;
+	}
 
 	return ret;
 }
@@ -773,10 +874,8 @@ static int qcom_pas_alloc_memory_region(struct qcom_pas *pas)
 	return 0;
 }
 
-static int qcom_pas_assign_memory_region(struct qcom_pas *pas)
+static int qcom_pas_init_assign_memory_region(struct qcom_pas *pas)
 {
-	struct qcom_scm_vmperm perm[MAX_ASSIGN_COUNT];
-	unsigned int perm_size;
 	int offset;
 	int ret;
 
@@ -795,57 +894,14 @@ static int qcom_pas_assign_memory_region(struct qcom_pas *pas)
 			return ret;
 		}
 
-		if (pas->region_assign_shared)  {
-			perm[0].vmid = QCOM_SCM_VMID_HLOS;
-			perm[0].perm = QCOM_SCM_PERM_RW;
-			perm[1].vmid = pas->region_assign_vmid;
-			perm[1].perm = QCOM_SCM_PERM_RW;
-			perm_size = 2;
-		} else {
-			perm[0].vmid = pas->region_assign_vmid;
-			perm[0].perm = QCOM_SCM_PERM_RW;
-			perm_size = 1;
-		}
-
 		pas->region_assign_phys[offset] = res.start;
 		pas->region_assign_size[offset] = resource_size(&res);
 		pas->region_assign_owners[offset] = BIT(QCOM_SCM_VMID_HLOS);
-
-		ret = qcom_scm_assign_mem(pas->region_assign_phys[offset],
-					  pas->region_assign_size[offset],
-					  &pas->region_assign_owners[offset],
-					  perm, perm_size);
-		if (ret < 0) {
-			dev_err(pas->dev, "assign memory %d failed\n", offset);
-			return ret;
-		}
 	}
 
 	return 0;
 }
 
-static void qcom_pas_unassign_memory_region(struct qcom_pas *pas)
-{
-	struct qcom_scm_vmperm perm;
-	int offset;
-	int ret;
-
-	if (!pas->region_assign_idx || pas->region_assign_shared)
-		return;
-
-	for (offset = 0; offset < pas->region_assign_count; ++offset) {
-		perm.vmid = QCOM_SCM_VMID_HLOS;
-		perm.perm = QCOM_SCM_PERM_RW;
-
-		ret = qcom_scm_assign_mem(pas->region_assign_phys[offset],
-					  pas->region_assign_size[offset],
-					  &pas->region_assign_owners[offset],
-					  &perm, 1);
-		if (ret < 0)
-			dev_err(pas->dev, "unassign memory %d failed\n", offset);
-	}
-}
-
 static int qcom_pas_setup_tmd(struct qcom_pas *pas, const struct qcom_pas_data *desc)
 {
 	struct qmi_tmd_client *tmd_inst;
@@ -964,6 +1020,12 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	pas->region_assign_count = min_t(int, MAX_ASSIGN_COUNT, desc->region_assign_count);
 	pas->region_assign_vmid = desc->region_assign_vmid;
 	pas->region_assign_shared = desc->region_assign_shared;
+
+	/* SDX75 and Hawi also list SM8650 as a fallback compatible. */
+	pas->region_assign_on_ssr = desc->region_assign_on_ssr &&
+		of_property_match_string(pdev->dev.of_node, "compatible",
+					 "qcom,sm8650-mpss-pas") == 0;
+
 	if (dtb_fw_name) {
 		pas->dtb_firmware_name = dtb_fw_name;
 		pas->dtb_pas_id = desc->dtb_pas_id;
@@ -978,10 +1040,16 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	if (ret)
 		goto free_rproc;
 
-	ret = qcom_pas_assign_memory_region(pas);
+	ret = qcom_pas_init_assign_memory_region(pas);
 	if (ret)
 		goto free_rproc;
 
+	if (!pas->region_assign_on_ssr) {
+		ret = qcom_pas_assign_memory_region(pas);
+		if (ret)
+			goto unassign_mem;
+	}
+
 	ret = qcom_pas_init_clock(pas);
 	if (ret)
 		goto unassign_mem;
@@ -1891,6 +1959,7 @@ static const struct qcom_pas_data sm8650_mpss_resource = {
 	.smem_host_id = 1,
 	.region_assign_idx = 2,
 	.region_assign_count = 3,
+	.region_assign_on_ssr = true,
 	.region_assign_vmid = QCOM_SCM_VMID_MSS_MSA,
 };
 

---
base-commit: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
change-id: 20261230-sm8650-pas-dsm-ssr-80a706c789c2

Best regards,
-- 
Sirius Crimson <crimson1984@foxmail.com>


