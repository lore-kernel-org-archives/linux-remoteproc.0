Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798567447;
	b=jxjExJe2GfHVGH85lIJrubmo+T4G91DnrnvScFUfhsPwl6SUbz8i2E43ot1/rnMC/53F
	 9c4C/yhtaGA5FuKudPUnwy+zNs/L5m40TmnywjNmtv76Wx81PBAW2UqAmji8bhf0JjF4S
	 w7icgwntuNu2UobjFBPFidTHbSZTSQ8vxnEW0Xja3TuKOchDtBZP0KznPxXHc1H2+4SSh
	 oXE4bszQJy7j9J5m7oPZ+jDCWS0rZYcOnTIfx06iPTtc7ic4aBQ9r3v5Bb9kaNtAu3pEN
	 jM1IN5f4XvjchLrxKYpYOIYoQ6/PtkGhbcQ3mWfWH4nww0jIATWL6lapznkXgKYN/Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567447;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TBSWtcrc5oMR/BOksAUfcd8SAXCGMpB71zMFTZxHhU8=;
	b=1dI5jFKsbzM1DI1Y8h/3bQ1xQgCfg5axdLSJtnn8IZ2rp6k9qqMoAkkpa2nP9jMi05Vs
	 I5cupuREFwAYrtVC2xQcX7/NBlUrzd3pf7n2ArHQ6OfPXPDbhOHRWV4wXEm2KX5RqJkkR
	 0XK4UlBWxdsSHQGaPoXqmqb2bAAb3nC+OnYQ2D9pkDS+l3X/W5g5A8qq9ZnrkXYdklDlq
	 jQ7UhJ3Wih4s56rBaZcFfk2+PZ5CKweq9rMxqOfQu023FP15pbPZO3pMJC+LE2GnG4/ls
	 rhITPAgSpjKpGBObyHNx2EWFEYYh+VZivBgw+t3Q4oatlyQTOY45VZyZJgKP0TTArYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7yjjy3R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2EF606A335;
	Tue, 29 Dec 2026 18:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7yjjy3R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798567447;
	b=UcAYlQvlitG7iE7QJBG+TVW5ZeXljstFngqD+CgT845kACHb/sYKsjEkaWchNYLqKTfO
	 25DNaBo5XeuBEkcCLBVREDbM22MLnw9qV1wFIfgfeOYH0Sgw7agF/xuyRdcqd299Tld/6
	 QLogFdmpJbvmtuZSSE7USsUxRvtzbJK4AlI2tWI6Pa5R4cZB90LmM7Dye9f4kvZmBWhV9
	 AB0MW89z5pKEzh2/m0jCB4+4EqUG2GT9QA4UPmnM7gUh2mIzdH97OCjtZ1LLvVaPmg4Vo
	 SEQUiTYjEEvkbelPnQOCcQBISlfjesC7l/pJG0KFmkB/MJESOdFGKoiuj8E5mb94FJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798567447;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TBSWtcrc5oMR/BOksAUfcd8SAXCGMpB71zMFTZxHhU8=;
	b=w9bF5GtrnmNRMOrwvkGOWOfmA2FWts5FFCCaxEVNji5/mOXAIGyaf/aqVIh6JLy6skOi
	 G1eU/li3mg7KJeRb4qIbOaJgBWoKS1TL76nVxA6Yb9hnOphztmDOvbjHYQgI1CCS57IuO
	 08y6dzgIHFFVJfQs90I/udmcR8inU3Yxd5yGgtjcI9Ga7hNE1mo2PtR9xyg74iP06jNbp
	 rhMxRl8SfczDTWqz4HmIgXIV366nF1JgofJ7cCEXndcvB+4Ey6S/6IMgplGS+emoKKDyB
	 Q0EVzizKggTNxrxRgdNLBCbwCwCtAnXZowV2Lsjs/6VkkXsHWbYD+2g5QYF4NGbhaLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24BB21F000DA;
	Tue, 29 Dec 2026 18:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567447;
	bh=TBSWtcrc5oMR/BOksAUfcd8SAXCGMpB71zMFTZxHhU8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g7yjjy3RgdmfKkHSFga+3m8yYw+8z8es8/VOWdZVdkSE2PQyrIrScpa4N3zaaoJI6
	 h+FLCYGcSnS/eJkWDIVkY8l+v7+by+MVdepZ+8BKlTKDpknndQIArGv/euMtJ/sdRM
	 +fEOIs6LVPVM0uVrDJk2q9qSeTEa6I0wgOYLLZTUYz1euQUS4zR4A6+ueTV+e8atac
	 mFXHnbECUYHiqceZS512wI00wU57gALXNCpJtF7Mqe2JYPB+kroxcDjuPc4bMAG8ey
	 6e2Sqd5+uPLOI0+NZT2s5rzyDi68850vmJlkYmxCSH5gvYdUwfCZTguPsPHfGGMZHC
	 GUwVcYq/hcmqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6E285883D;
	Tue, 29 Dec 2026 18:04:06 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 12:04:06 -0600
Subject: [PATCH RFC 1/2] remoteproc: qcom: pas: Move the memory assignment
 functions up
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
Message-Id: <20261229-pas-memory-each-start-v1-1-80d492c08c83@gmail.com>
References: <20261229-pas-memory-each-start-v1-0-80d492c08c83@gmail.com>
In-Reply-To: <20261229-pas-memory-each-start-v1-0-80d492c08c83@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798567445; l=5106;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=TPEIOHyhqHs37bHs+SDvP07Ev1vxgJsSkq0+YAZgrZ0=;
 b=4onC8KBJQ+BvD7amMz1DZQxFsNf5akaRNX7VL5srX9eL0KDgRGHVZmINIapCV1HlZjo3M/xsm
 ff9ScC70iHLAiOdGa+RS1yBA8+vycCfYIWDVflTQnAXO9VdwDWVX4qz
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

The next patch calls qcom_pas_assign_memory_region() and
qcom_pas_unassign_memory_region() from qcom_pas_start() and
qcom_pas_stop(). Move both in front of these. No functional change.

Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 146 ++++++++++++++++++-------------------
 1 file changed, 73 insertions(+), 73 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 57a111a0d..4196b93d4 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -305,6 +305,79 @@ static int qcom_pas_map_carveout(struct rproc *rproc, phys_addr_t mem_phys, size
 	return ret;
 }
 
+static int qcom_pas_assign_memory_region(struct qcom_pas *pas)
+{
+	struct qcom_scm_vmperm perm[MAX_ASSIGN_COUNT];
+	unsigned int perm_size;
+	int offset;
+	int ret;
+
+	if (!pas->region_assign_idx)
+		return 0;
+
+	for (offset = 0; offset < pas->region_assign_count; ++offset) {
+		struct resource res;
+
+		ret = of_reserved_mem_region_to_resource(pas->dev->of_node,
+							 pas->region_assign_idx + offset,
+							 &res);
+		if (ret) {
+			dev_err(pas->dev, "unable to resolve shareable memory-region index %d\n",
+				offset);
+			return ret;
+		}
+
+		if (pas->region_assign_shared)  {
+			perm[0].vmid = QCOM_SCM_VMID_HLOS;
+			perm[0].perm = QCOM_SCM_PERM_RW;
+			perm[1].vmid = pas->region_assign_vmid;
+			perm[1].perm = QCOM_SCM_PERM_RW;
+			perm_size = 2;
+		} else {
+			perm[0].vmid = pas->region_assign_vmid;
+			perm[0].perm = QCOM_SCM_PERM_RW;
+			perm_size = 1;
+		}
+
+		pas->region_assign_phys[offset] = res.start;
+		pas->region_assign_size[offset] = resource_size(&res);
+		pas->region_assign_owners[offset] = BIT(QCOM_SCM_VMID_HLOS);
+
+		ret = qcom_scm_assign_mem(pas->region_assign_phys[offset],
+					  pas->region_assign_size[offset],
+					  &pas->region_assign_owners[offset],
+					  perm, perm_size);
+		if (ret < 0) {
+			dev_err(pas->dev, "assign memory %d failed\n", offset);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static void qcom_pas_unassign_memory_region(struct qcom_pas *pas)
+{
+	struct qcom_scm_vmperm perm;
+	int offset;
+	int ret;
+
+	if (!pas->region_assign_idx || pas->region_assign_shared)
+		return;
+
+	for (offset = 0; offset < pas->region_assign_count; ++offset) {
+		perm.vmid = QCOM_SCM_VMID_HLOS;
+		perm.perm = QCOM_SCM_PERM_RW;
+
+		ret = qcom_scm_assign_mem(pas->region_assign_phys[offset],
+					  pas->region_assign_size[offset],
+					  &pas->region_assign_owners[offset],
+					  &perm, 1);
+		if (ret < 0)
+			dev_err(pas->dev, "unassign memory %d failed\n", offset);
+	}
+}
+
 static int qcom_pas_start(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
@@ -773,79 +846,6 @@ static int qcom_pas_alloc_memory_region(struct qcom_pas *pas)
 	return 0;
 }
 
-static int qcom_pas_assign_memory_region(struct qcom_pas *pas)
-{
-	struct qcom_scm_vmperm perm[MAX_ASSIGN_COUNT];
-	unsigned int perm_size;
-	int offset;
-	int ret;
-
-	if (!pas->region_assign_idx)
-		return 0;
-
-	for (offset = 0; offset < pas->region_assign_count; ++offset) {
-		struct resource res;
-
-		ret = of_reserved_mem_region_to_resource(pas->dev->of_node,
-							 pas->region_assign_idx + offset,
-							 &res);
-		if (ret) {
-			dev_err(pas->dev, "unable to resolve shareable memory-region index %d\n",
-				offset);
-			return ret;
-		}
-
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
-		pas->region_assign_phys[offset] = res.start;
-		pas->region_assign_size[offset] = resource_size(&res);
-		pas->region_assign_owners[offset] = BIT(QCOM_SCM_VMID_HLOS);
-
-		ret = qcom_scm_assign_mem(pas->region_assign_phys[offset],
-					  pas->region_assign_size[offset],
-					  &pas->region_assign_owners[offset],
-					  perm, perm_size);
-		if (ret < 0) {
-			dev_err(pas->dev, "assign memory %d failed\n", offset);
-			return ret;
-		}
-	}
-
-	return 0;
-}
-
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

-- 
2.43.0


