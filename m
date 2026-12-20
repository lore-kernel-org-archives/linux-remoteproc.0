Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760879;
	b=kDlwYajIEm3jf90r93qlxkCiMhe3HRTa5/3mFQqydMjFhi1uVuC62o3OL67eekqjGt3E
	 a1pcQT/9UUZH6OPE7G9vUwnOPzU0zRCSD8bhdVggVvwDNLO5/valOz5NenG3Fv+M5spHA
	 b9fSNguWR0MxtFYC4TAU0P99eK1fFoScMUFEDpEmm7lSzczCwR2/MYAUeAbqdEFmou2Qy
	 /TaQajFu/mkvgQ2zwzTCDKSkivkPSLRPxUIifdI98nAIRyhSuTGroxEYtnp0TtTDDGY8E
	 qGOzKpBjc0NhRBYiGyhEcet+1/v4m/SvF9Rk1fgMe3igPFdQOyVBzYzWsBJNaAQCd5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760879;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=hWxHDVVA6S2zehKLau+cu5mChE7N8isryFVB/1bCjt8=;
	b=M2T3Y1XfPPTHyxHnGAH/aSQZZEvCFkgtxi3pMEDtVYPnUv291cdDDhgg2GIP8bIoy45c
	 xf5bmS0oLVySd53czv+6OY/ngU8KGuCU7O8+R7v2lQPlMsle7l0TaC6y2Bh+MWi6+4vN3
	 ZRYL+nU/FBejcpm3tiunJUlvBGHspvc0OFHdqtMsothIEHWmqU/bMAo50SshBRAlp2uhJ
	 k8c5EzL3hJuI6yAhK1aHs4Nj+ehyXPYOUA/bJpVxY9u5DCZz1rsFO3TEnik5sZjTduL6U
	 p0pTtdH1QbLFE3006Ud7B3LtvWY2pWuQwdR+oAXIoGYYMfGZwA1EoKaSVIATE/gyGtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=B0wBJ8eH;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298B060A5BE7;
	Sun, 20 Dec 2026 10:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298B060A5BE7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=B0wBJ8eH
X-UUID: 4ae88d52fc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=hWxHDVVA6S2zehKLau+cu5mChE7N8isryFVB/1bCjt8=;
	b=B0wBJ8eHsunojceRrsJN/rlJvRYwr2+rq20sbHknNuTXRSRpOdMRKz7aLt19Ra9JM5cai0e9GucQZcJM08p2njK2wgDYULEliYvn1Zo83rvC1xpR+bCYwGbSCWVVPuQJag7cQ4M2Umras8z1aRWk2Uot578uVBAhkLVPtfWWW94=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:344041ee-42f9-4f82-844e-83f422629356,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:f2f0aa54-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4ae88d52fc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 567052615; Sun, 20 Dec 2026 18:01:14 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:13 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:12 +0800
From: Kyrie Wu <kyrie.wu@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Sakari Ailus
	<sakari.ailus@linux.intel.com>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen
	<andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>, Houlong Wei
	<houlong.wei@mediatek.com>, Nathan Chancellor <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, Kyrie Wu <kyrie.wu@mediatek.com>, "Hans
 Verkuil" <hverkuil+cisco@kernel.org>, Sebastian Fricke
	<sebastian.fricke@collabora.com>, Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>, Haoxiang Li
	<lihaoxiang@isrc.iscas.ac.cn>, Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Alexandre Courbot
	<acourbot@chromium.org>, Xiaoyong Lu <xiaoyong.lu@mediatek.com>, George Sun
	<george.sun@mediatek.com>, <linux-remoteproc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-media@vger.kernel.org>,
	<llvm@lists.linux.dev>
Subject: [PATCH 24/34] media: mediatek: vcodec: balance SCP firmware and IPI teardown
Date: Sun, 20 Dec 2026 18:00:18 +0800
Message-ID: <20261220100028.2627682-25-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N

Unregister installed SCP IPIs before shutting down decoder firmware on
last-context close. Retain the SCP provider reference for reopen and
release it exactly once during final teardown.

Use the recorded IPI bitmap for both runtime and final cleanup, allow
explicit IPI unregister, and preserve the selected firmware-use value.
Initialization failures continue to balance the SCP provider get/put.

Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/common/mtk_vcodec_fw_scp.c         | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_scp.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_scp.c
index 73039adda4a8..79bec1106d37 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_scp.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_scp.c
@@ -29,6 +29,11 @@ static int mtk_vcodec_scp_set_ipi_register(struct mtk_vcodec_fw *fw, int id,
 					   mtk_vcodec_ipi_handler handler,
 					   const char *name, void *priv)
 {
+	if (!handler) {
+		scp_ipi_unregister(fw->scp, id);
+		return 0;
+	}
+
 	return scp_ipi_register(fw->scp, id, handler, priv);
 }
 
@@ -38,8 +43,26 @@ static int mtk_vcodec_scp_ipi_send(struct mtk_vcodec_fw *fw, int id, void *buf,
 	return scp_ipi_send(fw->scp, id, buf, len, wait);
 }
 
-static void mtk_vcodec_scp_release(struct mtk_vcodec_fw *fw)
+static void mtk_vcodec_scp_unregister_ipis(struct mtk_vcodec_fw *fw)
+{
+	unsigned long id;
+
+	for_each_set_bit(id, fw->registered_ipis, MTK_VCODEC_MAX_IPIS) {
+		scp_ipi_unregister(fw->scp, id);
+		clear_bit(id, fw->registered_ipis);
+	}
+}
+
+static void mtk_vcodec_scp_runtime_release(struct mtk_vcodec_fw *fw)
+{
+	mtk_vcodec_scp_unregister_ipis(fw);
+	rproc_shutdown(scp_get_rproc(fw->scp));
+}
+
+static void mtk_vcodec_scp_deinit(struct mtk_vcodec_fw *fw)
 {
+	mtk_vcodec_fw_runtime_release(fw);
+	mtk_vcodec_scp_unregister_ipis(fw);
 	scp_put(fw->scp);
 }
 
@@ -50,7 +73,9 @@ static const struct mtk_vcodec_fw_ops mtk_vcodec_rproc_msg = {
 	.map_dm_addr = mtk_vcodec_vpu_scp_dm_addr,
 	.ipi_register = mtk_vcodec_scp_set_ipi_register,
 	.ipi_send = mtk_vcodec_scp_ipi_send,
-	.release = mtk_vcodec_scp_release,
+	.release = mtk_vcodec_scp_deinit,
+	.runtime_release = mtk_vcodec_scp_runtime_release,
+	.deinit = mtk_vcodec_scp_deinit,
 };
 
 struct mtk_vcodec_fw *mtk_vcodec_fw_scp_init(void *priv, enum mtk_vcodec_fw_use fw_use)
@@ -87,6 +112,7 @@ struct mtk_vcodec_fw *mtk_vcodec_fw_scp_init(void *priv, enum mtk_vcodec_fw_use
 	fw->type = SCP;
 	fw->ops = &mtk_vcodec_rproc_msg;
 	fw->scp = scp;
+	fw->fw_use = fw_use;
 
 	return fw;
 }
