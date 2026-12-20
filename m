Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760883;
	b=SX37o8b0WiUQHZ8428PP1RgDDkv/OEPzpSsQ5WohcfomMcithWCWu15wpWgE2POwAM3D
	 vQu2E53MPWFDKCRNWzJb1T3vg4/m0vNE3qgAgJoso16mogt/2A5Q/Ercs/llxBgP2VabQ
	 cgepeLbDZYp25I5yWqu9CcXPsgCLh8oAqGHfr/BSKL7jtI2+twzHBTK6vZBbwH+yqwm6F
	 JFhOuabJS35PdDd88XVTvFA4Eh8q/F4dDJsgVQS/Lw5Ky8DxgmhGIDJ5/Ef0nrpA6c6N1
	 BAkpbXUGAd/tIZkS1LDChz5oVDWXOhAi36FITYlXPBw+5KKSYETFk2yUma3nFL68pAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760883;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=dJyndJkzFlXsvyhXyBcfm8BdtUTa+3QpexKWCOEyHP4=;
	b=Rt4Tw7bO1SQb3x32RHIPLtgLGK5cev30cLo4TVTzQKagzYHMZuZ3eH7QBvJo00qo57aH
	 NqXK8JYtOlpltZN64gx3NxUSZzUcN2Q8AphYwiSHZ8f+COVXvqCeiQH62PIWEcPVhzOX/
	 BWgb7Cnmh0hcmvzvFG6UxQD7nMQWBuwJIlvoMErJc2pagz48j7ZDHd32helsS+Pfq1/Bp
	 wgFkOcxB83kLwqmqu+RV1+Se2uCLvzq9GcQPQp2m7kmUD9eBxJqERog9CSc7toiI1KXwk
	 Zpf+IhuADDCaHY3DvRiXgDtq+ODjMSc8DiRPQupAw3T6QvPJ7KT3/HsQOTa1IaqpLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Zswlf37R;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DE360A261E;
	Sun, 20 Dec 2026 10:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DE360A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Zswlf37R
X-UUID: 4e19a2c2fc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=dJyndJkzFlXsvyhXyBcfm8BdtUTa+3QpexKWCOEyHP4=;
	b=Zswlf37RQGnoNYm4c65HGYL7aaGfkfn2sXjvmkOfz8S8/gbTI0Mvh5R1nPyWgbjsEWZVXaHKm9Dgvln2wvZsGqx1o8VYIVawZeyKL2IVq1CsTZX9X86ESKFg/2zVJRbOb9+NVyZuNLEWdmEZ7L1wf1yUKAZ5Bvt3njxyYHt7jyY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:d084b4b8-5739-4c07-9118-faaf7b2bf50f,IP:0,U
	RL:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-20
X-CID-META: VersionHash:d36851b,CLOUDID:a0df9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:1|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC
	:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4e19a2c2fc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 254963485; Sun, 20 Dec 2026 18:01:20 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:18 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:17 +0800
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
Subject: [PATCH 27/34] media: mediatek: vcodec: serialize debugfs instance publication and removal
Date: Sun, 20 Dec 2026 18:00:21 +0800
Message-ID: <20261220100028.2627682-28-kyrie.wu@mediatek.com>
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

Initialize each debugfs instance record before publishing it and serialize
list and count changes with readers. Removal now waits for a reader holding
dbgfs_lock before freeing the record and allowing the decoder context to be
freed.

Initialize the mutex before exposing the debugfs file and document the
list, count and command data protected by it.

Fixes: 5e488a4fd859 ("media: mediatek: vcodec: Add a debugfs file to get different useful information")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/common/mtk_vcodec_dbgfs.c     | 15 +++++++++------
 .../mediatek/vcodec/common/mtk_vcodec_dbgfs.h     |  2 +-
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
index a9e52a32079d..30ee9815d06f 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
@@ -170,12 +170,13 @@ void mtk_vcodec_dbgfs_create(struct mtk_vcodec_dec_ctx *ctx)
 	if (!dbgfs_inst)
 		return;
 
-	list_add_tail(&dbgfs_inst->node, &vcodec_dev->dbgfs.dbgfs_head);
-
-	vcodec_dev->dbgfs.inst_count++;
-
 	dbgfs_inst->inst_id = ctx->id;
 	dbgfs_inst->vcodec_ctx = ctx;
+
+	mutex_lock(&vcodec_dev->dbgfs.dbgfs_lock);
+	list_add_tail(&dbgfs_inst->node, &vcodec_dev->dbgfs.dbgfs_head);
+	vcodec_dev->dbgfs.inst_count++;
+	mutex_unlock(&vcodec_dev->dbgfs.dbgfs_lock);
 }
 EXPORT_SYMBOL_GPL(mtk_vcodec_dbgfs_create);
 
@@ -183,14 +184,16 @@ void mtk_vcodec_dbgfs_remove(struct mtk_vcodec_dec_dev *vcodec_dev, int ctx_id)
 {
 	struct mtk_vcodec_dbgfs_inst *dbgfs_inst;
 
+	mutex_lock(&vcodec_dev->dbgfs.dbgfs_lock);
 	list_for_each_entry(dbgfs_inst, &vcodec_dev->dbgfs.dbgfs_head, node) {
 		if (dbgfs_inst->inst_id == ctx_id) {
 			vcodec_dev->dbgfs.inst_count--;
 			list_del(&dbgfs_inst->node);
 			kfree(dbgfs_inst);
-			return;
+			break;
 		}
 	}
+	mutex_unlock(&vcodec_dev->dbgfs.dbgfs_lock);
 }
 EXPORT_SYMBOL_GPL(mtk_vcodec_dbgfs_remove);
 
@@ -209,8 +212,8 @@ static void mtk_vcodec_dbgfs_vdec_init(struct mtk_vcodec_dec_dev *vcodec_dev)
 
 	vcodec_dev->dbgfs.inst_count = 0;
 	INIT_LIST_HEAD(&vcodec_dev->dbgfs.dbgfs_head);
-	debugfs_create_file("vdec", 0200, vcodec_root, vcodec_dev, &vdec_fops);
 	mutex_init(&vcodec_dev->dbgfs.dbgfs_lock);
+	debugfs_create_file("vdec", 0200, vcodec_root, vcodec_dev, &vdec_fops);
 }
 
 static void mtk_vcodec_dbgfs_venc_init(struct mtk_vcodec_enc_dev *vcodec_dev)
diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.h b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.h
index 073d2fedb54a..413f5f932ce8 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.h
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.h
@@ -35,7 +35,7 @@ struct mtk_vcodec_dbgfs_inst {
  * struct mtk_vcodec_dbgfs  - dbgfs information
  * @dbgfs_head:  list head used to link each instance
  * @vcodec_root: vcodec dbgfs entry
- * @dbgfs_lock:  dbgfs lock used to protect dbgfs_buf
+ * @dbgfs_lock:  lock protecting commands, instance list and count
  * @dbgfs_buf:   dbgfs buf used to store dbgfs cmd
  * @buf_size:    buffer size of dbgfs
  * @inst_count:  the count of total instance
