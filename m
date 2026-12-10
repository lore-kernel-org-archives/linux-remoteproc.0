Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933606;
	b=xBr3Q2vRd3VgegBKl0W5FkxbhfN3vwuHwkkIV7OvCUeAMD5cYTDQfMMtN+bsdVKSrgtW
	 GqVJUDTaXJASzRtcCZUx94e8euBHlHkU1d9aQ9xbgJ8wdiP4LJ6CotU9eojWABggj1a/k
	 I15kT5fa2WH5RnLfJRDQ6/jUOPTojmyKvKI8tKpxwTlo9XcEwLlblW/NRzLlnlIHiadKJ
	 9uWV5yuxCgy7X5PAtkGyjzBqRm14f+CPdylvNrOKkH/iLvXw7v3nNJrjb02oHJ9jETPlr
	 ixbDRyAatI7gpyxuChAoMxprBAE7PmQ9e6+QAvpnCVNbkQDJzElC9/yJCoUwskkDzBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=15geOHIn6fLDuuxuT+PkRtAzGCrR/GqXPLGZC3FLbms=;
	b=brnFSpMN6XA/ALqmosFWthcr23Ews4AuSmXQmXIfbCGwkFeW8d0/8ejSo2CYowFWe9h3
	 hnpbjfbFw/XQ0mwh7anJs78qTFRsSHAgl94U0jeKAwHbzoT0AvRr91hGSQue+JGVm4WVK
	 Hp4HjXajEHa3xYFXeWUq84WsYB1udOHJCZMjN6jfcwQEpcEmrwjtbhalG8f9B+ppLY4NC
	 mGO705m3EctJ3rgTPXKrXOhfKJcxaF4YUBLcW0oS6buGjI09sAdS99sKN3SMY5cstqJrg
	 jBHin1BqOZVNYWFsc8rznl5dLnp5M6AZqel75Qm0K61Px086eey40AxMVjd9wKb1TVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sr2pLGoN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCB5606A32E;
	Thu, 10 Dec 2026 20:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sr2pLGoN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1216C1F00A13;
	Thu, 10 Dec 2026 20:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933605;
	bh=15geOHIn6fLDuuxuT+PkRtAzGCrR/GqXPLGZC3FLbms=;
	h=From:To:Cc:Subject:Date;
	b=Sr2pLGoNh2vRrUiJTxSq8l3xxrLDxZ2pXfHQjVrNlpW9KldPuxryLb4SWIreR4/kT
	 vbSbLRKtzJGc/OVu1SuWY3Zz+tpLmBqF7ADdG4+XPCFVULk/fBGGFs4FdwU0havXL3
	 mTMnGHRa7AYxH/TSlcTRRULvUvyZFAFvi8qKZovciTa8pTVfh9oCjH98xtBIWNXQzU
	 naZ9N6ORrcxc0oNXQruF6Z+mtZX+Ud8CtsJSgQnPnB0aeXNsBuFEZgMTYHOiPsoMFZ
	 QF1GatNo95tm5Ghi3rvFI0+SkCsBw8TW4HwtYlbbjDzqfZ6fhKFM46UfoCC/jti4fj
	 xl1/edNMrSmbQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Alex Elder <elder@kernel.org>,
	Alex Elder <elder@riscstar.com>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rishabh Bhatnagar <rishabhb@codeaurora.org>,
	Siddharth Gupta <sidgup@codeaurora.org>,
	Uday Khare <udaykhare77@gmail.com>
Subject: [RESEND 0/2] remoteproc: qcom: Fix glink and SSR subdevice error handling
Date: Thu, 10 Dec 2026 20:13:07 +0000
Message-ID: <20261210201321.3595380-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

Resending the two remaining Qualcomm patches from the original
remoteproc series (patches 07/10 and 08/10, which Mathieu Poirier left
for Bjorn Andersson to pick up), rebased onto linux-next and collecting
the Reviewed-by tag from Alex Elder on patch 2/2.

Cc: Alex Elder <elder@kernel.org>
Cc: Alex Elder <elder@riscstar.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rishabh Bhatnagar <rishabhb@codeaurora.org>
Cc: Siddharth Gupta <sidgup@codeaurora.org>
Cc: Uday Khare <udaykhare77@gmail.com>

Lee Jones (2):
  remoteproc: qcom: Clear glink->node on allocation failure
  remoteproc: qcom: Skip unregistering uninitialised SSR subdevice

 drivers/remoteproc/qcom_common.c | 5 +++++
 1 file changed, 5 insertions(+)

-- 
2.56.1.987.g2ec0ab4260-goog

