Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155952;
	b=UACZaUU+B0kTr2+YTFb5ajDgt0KqNV/kl2wWl+3IXWeN5uBtK33KLKMIYAgHeQjJ9JEt
	 RkHhFYvfj69/NnnbiUh3yhbD6QRhqF4+M2RUs8ZcP2FwtRTF6kIqed+xkS6B0lOOV2GTq
	 YrWQx9hcIiwwI+3WwoP7cJcmT5vFgfZOGkJW8Mo+0awxKu5vf22kprCblfpNYQjTJKhve
	 d2p72sUuNYkhnzCYH07PARjI/fic/6JywZd58zjLEiQvZ6USdbON1ydb4sNJ9Tl1yb5nD
	 oQeBxwuqzIdt0OeHgtks2wK4anMTdM5IAwNKdIoziXHWTvmDNfyGAA9+1ytEFyTGBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155952;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=H3Y3S/Ft3WnwR/4KchWNNiYoDJmSEzBUIKJLmLNJK7A=;
	b=c5IZqG+wf31KxPD6x5dnHBt9IKicjY53fqELwaQMEJkdlTgLnygZPXsX2Tkwqg3JNijx
	 DpiMOaXCCAh3ndhSShWaPB/mxzO/SLSN7Wa6Jun6zClnYe1O22LGcvYEQZui0e/Oqa+uU
	 D13OEg9aZIZI4XoHmCNGHzpcHjsZCrfyB0a5TQr7GHk3n00azvnNI3pzfXjrk3Pcs5Peb
	 YezABZE5oL0XxCNToTtIvMfGXq331M629W7wsjcPgEtH/xoJ7MOv6aRVZdzFxeWbRycV+
	 3itTUs725k31yxV0PAcIPigaTlis0zG8ShcmZHTXsmiADud0LtvFCH4MfRAwCgQ2aRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gFyjo1O0;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48A2606A31A
	for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 23:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gFyjo1O0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=H3
	Y3S/Ft3WnwR/4KchWNNiYoDJmSEzBUIKJLmLNJK7A=; b=gFyjo1O03agErTPgOz
	5WvmnTD+QAe7KUr9zhCbZ9QVqC7bCSgliLzW65nU92SyXRQpimJ3tptTcVoSwa52
	1tYWeuCV2wP4rkvYyoUPX3BYgDp4zScd/4ljDOrW4J8ATbRF1Cd7NIHvk0qpfL3o
	JTuIaGbLiTXLA87b97Y5aEawg=
Received: from shaos.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3fuadri1rQVlgMQ--.35184S2;
	Fri, 25 Dec 2026 07:45:33 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: andersson@kernel.org,
	mathieu.poirier@linaro.org
Cc: linux-remoteproc@vger.kernel.org
Subject: [PATCH] remoteproc: validate ELF section-name bounds
Date: Thu, 24 Dec 2026 23:45:33 +0000
Message-Id: <20261224234533.2358107-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PCgvCgD3fuadri1rQVlgMQ--.35184S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFW3ur4DAr45Kr1xZFW7XFb_yoW5AFW5pF
	ZIka48Kry3KF98XrnrXr1jy3WrZw4kG3WUGryxWF1vy34jqrykJa1rKF9xCFZ5ZFWDX34a
	gFWYqr1xCF4xAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UeHqxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8h34B2strp1aKAAA3X

find_table() uses the section-name string table and each section's
sh_name without checking that the table lies in the firmware image or that a
name is terminated within the table. A malformed ELF can therefore make
strcmp() read past the firmware allocation while searching for
.resource_table.

Validate the string-table range, each name offset, and the terminating NUL
before comparing a section name.

Fixes: f31e339f1b9b ("remoteproc: Add elf64 support in elf loader")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: QEMU with KASAN: the malformed ELF triggers a slab out-of-bounds read in strcmp() on the unmodified kernel and is rejected with -EINVAL after this change; a valid .resource_table control succeeds.
Patch and validation summary: https://gist.github.com/shaos26/291fc92a4aaf17e2f3b360998a27b02f

drivers/remoteproc/remoteproc_elf_loader.c |   17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/remoteproc_elf_loader.c b/drivers/remoteproc/remoteproc_elf_loader.c
index 0eb4d53d1c168..819e8e3d737cb 100644
--- a/drivers/remoteproc/remoteproc_elf_loader.c
+++ b/drivers/remoteproc/remoteproc_elf_loader.c
@@ -21,6 +21,7 @@
 #include <linux/firmware.h>
 #include <linux/remoteproc.h>
 #include <linux/elf.h>
+#include <linux/string.h>
 
 #include "remoteproc_internal.h"
 #include "remoteproc_elf_helpers.h"
@@ -290,6 +291,7 @@ find_table(struct device *dev, const struct firmware *fw)
 	const u8 *elf_data = (void *)fw->data;
 	u8 class = fw_elf_get_class(fw);
 	size_t fw_size = fw->size;
+	u64 name_table_offset, name_table_size;
 	const void *ehdr = elf_data;
 	u16 shnum = elf_hdr_get_e_shnum(class, ehdr);
 	u32 elf_shdr_get_size = elf_size_of_shdr(class);
@@ -301,13 +303,26 @@ find_table(struct device *dev, const struct firmware *fw)
 	/* Compute name table section header entry in shdr array */
 	name_table_shdr = shdr + (shstrndx * elf_shdr_get_size);
 	/* Finally, compute the name table section address in elf */
-	name_table = elf_data + elf_shdr_get_sh_offset(class, name_table_shdr);
+	name_table_offset = elf_shdr_get_sh_offset(class, name_table_shdr);
+	name_table_size = elf_shdr_get_sh_size(class, name_table_shdr);
+	if (name_table_offset > fw_size ||
+	    name_table_size > fw_size - name_table_offset) {
+		dev_err(dev, "Section name table is out of bounds\n");
+		return NULL;
+	}
+	name_table = elf_data + name_table_offset;
 
 	for (i = 0; i < shnum; i++, shdr += elf_shdr_get_size) {
 		u64 size = elf_shdr_get_sh_size(class, shdr);
 		u64 offset = elf_shdr_get_sh_offset(class, shdr);
 		u32 name = elf_shdr_get_sh_name(class, shdr);
 
+		if (name >= name_table_size ||
+		    !memchr(name_table + name, '\0', name_table_size - name)) {
+			dev_err(dev, "Section name is out of bounds\n");
+			return NULL;
+		}
+
 		if (strcmp(name_table + name, ".resource_table"))
 			continue;
 

