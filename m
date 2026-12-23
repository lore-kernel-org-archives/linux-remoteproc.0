Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043338;
	b=oijZ7gK01vbJ2SN5RYkZ4nnN2L1azw2LqBhemZc8cYYndMnWv4sSw2awRpAO59oqkWs6
	 gms7n2oHdPN8Guxe/5py+LmkolAh3kCaqe3HGJU9KQd7ghilDggAq7NSXrqHfcP8/gEYR
	 Vum3fiWVqSB76S0uKS1PLM4IpM4a47eK3pv5Vkr8uilA4U/N0dHAovux0XT1JDiAfArxZ
	 iweo1vIHcYChbGxJv4BwdGIBvi9o4Bn1he0tWnIBhgRFLCBQKiHOs4AkIyMD4zLkVt2Hr
	 We623noLxZA4HmMldvSBYDttfniJLsvOUJNyu+wjyjQ4yX0TX/JfZ2s+v2ZzvsxnkaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LPlaNiyPu76pRHj4g4zdhSt7W1sCv6vjONMeKykLl7E=;
	b=HWLPfBf5UWvCWxPETmRxqaWT8k6bN4m7amW62VvooX05v/kjZdtTdfZuTztbqbiQnR4s
	 gwnoSMZqr+O4gnWubaBCd00OCfZ82HNZO4kvs2qA92biFHgBXXBNSVXuuHqp+0O+c5wrH
	 SiMLNL5nT9iEd4U2Kbfq+HxcHPvUiuf25oPXul5Xha9muGOy7AAGuy7SNXxzrwwc/7ODC
	 dwVHF0FdVU+TY96n9gaverEfw7BSebDkfKzcrQvCCp1i/Ssa0+alQTVg+JWnH+FIUFQRB
	 x5DVHED5VlgpaNU7+lDTTA9SbJ8qX6c017ynkq6X0FD8WZlfWD+RILxxYf/yR6mCdjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPutr3kQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5BC606A31A;
	Wed, 23 Dec 2026 16:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPutr3kQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B20D51F000D9;
	Wed, 23 Dec 2026 16:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043338;
	bh=LPlaNiyPu76pRHj4g4zdhSt7W1sCv6vjONMeKykLl7E=;
	h=From:To:Cc:Subject:Date;
	b=kPutr3kQVdEPm1j4pM1GDedP3FIV88Viv7bjmyRC/POhmXhE59v2K41QG81zm/ydt
	 QDNum7rE5W6YiR8w/hWQEpr9OetuvE919kMRY8JeCWiOBLNls2ClImtO/JNtIAIL4u
	 x9GPINU2n/VLIf11cqS9rQMlvri10cUBUv6T+tN76bF4wDl1rm6mkbX4CRmgCpIfa4
	 xWekN6vHR5RBhAFN236FItovHgwtTG63tAWKa2u3ePjeNextkPXUnG7qEz/mTFuFk0
	 L0y6dghA66ltN/w1cCIqhHfg9LpmPbZg6KJPfoqrW44C3wMwIdGXzoPmBFpyVrUyX0
	 p4a89hQR5JVQQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Brian Masney <bmasney@redhat.com>,
	Chrispine Tinega <dev@chrispinetinega.com>,
	Francesco Valla <francesco@valla.it>,
	Lianjie Wang <karin0.zst@gmail.com>,
	Lianjie Wang <lian@is.s.u-tokyo.ac.jp>,
	Yu Zhang <yuz08559@gmail.com>
Subject: [GIT PULL] rpmsg updates for v7.5
Date: Wed, 23 Dec 2026 10:28:55 -0600
Message-ID: <20261223162855.42851-1-andersson@kernel.org>
X-Mailer: git-send-email 2.56.1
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


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/remoteproc/linux.git rpmsg-v7.5

for you to fetch changes up to e4a3ce840f78363d281bf1ff4da1961b63b58bd1:

  rpmsg: char: Drop messages that arrive while the device is closed (2026-12-09 10:39:51 -0600)

----------------------------------------------------------------
rpmsg updates for v7.5

Drop messages that arrive while an rpmsg character device is closed so
its receive queue cannot grow without a reader. Serialize the incoming
flow-control ioctl with endpoint teardown.

Reject virtio rpmsg messages shorter than their headers, bound buffer
sizes read from virtio configuration space, and correct the alignment
of the configuration layout.

Simplify Qualcomm GLINK RPM driver registration.

----------------------------------------------------------------
Brian Masney (1):
      rpmsg: qcom_glink_rpm: convert to subsys_platform_driver()

Chrispine Tinega (1):
      rpmsg: char: Drop messages that arrive while the device is closed

Francesco Valla (1):
      virtio_rpmsg: Fix config space alignment

Lianjie Wang (2):
      rpmsg: virtio: Bound the buffer sizes read from config space
      rpmsg: virtio: Reject a message shorter than its header

Yu Zhang (1):
      rpmsg: char: take ept_lock in the SET_INCOMING_FLOWCONTROL ioctl

 drivers/rpmsg/qcom_glink_rpm.c     | 12 +---------
 drivers/rpmsg/rpmsg_char.c         | 47 +++++++++++++++++++++++++++++++++-----
 drivers/rpmsg/virtio_rpmsg_bus.c   | 14 ++++++++----
 include/linux/rpmsg/virtio_rpmsg.h |  2 +-
 4 files changed, 53 insertions(+), 22 deletions(-)
